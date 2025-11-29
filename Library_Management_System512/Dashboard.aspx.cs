using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Library_Management_System512
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Load dashboard statistics
                LoadDashboardStats();

                // Load recent data
                LoadRecentLoans();
                LoadOverdueBooks();
                LoadRecentTransactions();


            }
        }

        private void LoadDashboardStats()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                connection.Open();

                // Total Books
                string booksQuery = "SELECT COUNT(*) FROM Books";
                using (SqlCommand command = new SqlCommand(booksQuery, connection))
                {
                    totalBooks.InnerText = command.ExecuteScalar().ToString();
                }

                // Total Members
                string membersQuery = "SELECT COUNT(*) FROM Members WHERE Status = 'Active'";
                using (SqlCommand command = new SqlCommand(membersQuery, connection))
                {
                    totalMembers.InnerText = command.ExecuteScalar().ToString();
                }

                // Active Loans
                string loansQuery = "SELECT COUNT(*) FROM Loans WHERE LoanStatus = 'Active'";
                using (SqlCommand command = new SqlCommand(loansQuery, connection))
                {
                    activeLoans.InnerText = command.ExecuteScalar().ToString();
                }

                // Pending Fines
                string finesQuery = "SELECT ISNULL(SUM(FineAmount - PaidAmount), 0) FROM Fines WHERE FineStatus IN ('Unpaid', 'Partial')";
                using (SqlCommand command = new SqlCommand(finesQuery, connection))
                {
                    decimal finesAmount = (decimal)command.ExecuteScalar();
                    pendingFines.InnerText = $"${finesAmount:F2}";
                }

                // Total Authors
                string authorsQuery = "SELECT COUNT(*) FROM Authors";
                using (SqlCommand command = new SqlCommand(authorsQuery, connection))
                {
                    totalAuthors.InnerText = command.ExecuteScalar().ToString();
                }

                // Total Publishers
                string publishersQuery = "SELECT COUNT(*) FROM Publishers";
                using (SqlCommand command = new SqlCommand(publishersQuery, connection))
                {
                    totalPublishers.InnerText = command.ExecuteScalar().ToString();
                }
            }
        }

        private void LoadRecentLoans()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;
            StringBuilder html = new StringBuilder();

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT TOP 5 
                        m.FirstName + ' ' + m.LastName as MemberName,
                        b.Title as BookTitle,
                        l.DueDate,
                        l.LoanStatus
                    FROM Loans l
                    INNER JOIN Members m ON l.MemberID = m.MemberID
                    INNER JOIN BookCopies bc ON l.CopyID = bc.CopyID
                    INNER JOIN Books b ON bc.BookID = b.BookID
                    ORDER BY l.LoanDate DESC";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    connection.Open();
                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            string memberName = reader["MemberName"].ToString();
                            string bookTitle = reader["BookTitle"].ToString();
                            DateTime dueDate = Convert.ToDateTime(reader["DueDate"]);
                            string status = reader["LoanStatus"].ToString();

                            string statusClass = status.ToLower() == "active" ? "status-active" :
                                              status.ToLower() == "overdue" ? "status-overdue" : "status-pending";

                            html.Append($@"
                                <tr>
                                    <td>{memberName}</td>
                                    <td>{bookTitle}</td>
                                    <td>{dueDate:MMM dd, yyyy}</td>
                                    <td><span class='status-badge {statusClass}'>{status}</span></td>
                                </tr>");
                        }
                    }
                }
            }

            recentLoansTable.InnerHtml = html.ToString();
        }

        private void LoadOverdueBooks()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;
            StringBuilder html = new StringBuilder();

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT TOP 5 
                        b.Title as BookTitle,
                        m.FirstName + ' ' + m.LastName as MemberName,
                        DATEDIFF(day, l.DueDate, GETDATE()) as OverdueDays
                    FROM Loans l
                    INNER JOIN Members m ON l.MemberID = m.MemberID
                    INNER JOIN BookCopies bc ON l.CopyID = bc.CopyID
                    INNER JOIN Books b ON bc.BookID = b.BookID
                    WHERE l.LoanStatus = 'Active' 
                    AND l.DueDate < GETDATE()
                    ORDER BY l.DueDate ASC";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    connection.Open();
                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            string bookTitle = reader["BookTitle"].ToString();
                            string memberName = reader["MemberName"].ToString();
                            int overdueDays = Convert.ToInt32(reader["OverdueDays"]);

                            html.Append($@"
                                <tr>
                                    <td>{bookTitle}</td>
                                    <td>{memberName}</td>
                                    <td>{overdueDays} days</td>
                                </tr>");
                        }
                    }
                }
            }

            overdueBooksTable.InnerHtml = html.ToString();
        }

        private void LoadRecentTransactions()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["LibraryConnectionString"].ConnectionString;
            StringBuilder html = new StringBuilder();

            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT TOP 5 
                        TransactionType,
                        Amount,
                        TransactionDate,
                        PaymentStatus
                    FROM Transactions 
                    ORDER BY TransactionDate DESC";

                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    connection.Open();
                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            string type = reader["TransactionType"].ToString();
                            decimal amount = Convert.ToDecimal(reader["Amount"]);
                            DateTime date = Convert.ToDateTime(reader["TransactionDate"]);
                            string status = reader["PaymentStatus"].ToString();

                            string statusClass = status.ToLower() == "completed" ? "status-available" :
                                              status.ToLower() == "pending" ? "status-pending" : "status-overdue";

                            html.Append($@"
                                <tr>
                                    <td>{type}</td>
                                    <td>${amount:F2}</td>
                                    <td>{date:MMM dd, yyyy}</td>
                                    <td><span class='status-badge {statusClass}'>{status}</span></td>
                                </tr>");
                        }
                    }
                }
            }

            recentTransactionsTable.InnerHtml = html.ToString();
        }
    }
}