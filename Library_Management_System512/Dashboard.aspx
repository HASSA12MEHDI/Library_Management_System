<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Library_Management_System512.Dashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Dashboard specific styles */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
            gap: 24px;
            margin-bottom: 32px;
        }

        .stat-card {
            background: var(--surface);
            border-radius: 12px;
            padding: 24px;
            box-shadow: var(--shadow);
            border: 1px solid var(--border);
            transition: all 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-lg);
        }

        .stat-header {
            display: flex;
            align-items: center;
            margin-bottom: 16px;
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            color: white;
        }

        .icon-books { background: linear-gradient(135deg, #8b5cf6, #a78bfa); }
        .icon-members { background: linear-gradient(135deg, #06b6d4, #22d3ee); }
        .icon-loans { background: linear-gradient(135deg, #10b981, #34d399); }
        .icon-fines { background: linear-gradient(135deg, #f59e0b, #fbbf24); }
        .icon-authors { background: linear-gradient(135deg, #ef4444, #f87171); }
        .icon-publishers { background: linear-gradient(135deg, #6366f1, #818cf8); }

        .stat-info {
            flex: 1;
        }

        .stat-value {
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 4px;
        }

        .stat-label {
            font-size: 14px;
            color: var(--text-secondary);
            font-weight: 500;
        }

        .stat-change {
            font-size: 12px;
            font-weight: 600;
            padding: 4px 8px;
            border-radius: 20px;
            background: rgba(16, 185, 129, 0.1);
            color: var(--success);
        }

        /* Charts and Tables Grid */
        .content-grid {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 24px;
            margin-bottom: 32px;
        }

        .card {
            background: var(--surface);
            border-radius: 12px;
            padding: 24px;
            box-shadow: var(--shadow);
            border: 1px solid var(--border);
        }

        .card-header {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }

        .card-title {
            font-size: 18px;
            font-weight: 600;
            color: var(--text-primary);
        }

        .card-actions {
            display: flex;
            gap: 8px;
        }

        .btn-icon {
            background: none;
            border: none;
            color: var(--text-secondary);
            cursor: pointer;
            padding: 6px;
            border-radius: 6px;
            transition: all 0.3s ease;
        }

        .btn-icon:hover {
            background: var(--background);
            color: var(--primary);
        }

        /* Tables */
        .data-table {
            width: 100%;
            border-collapse: collapse;
        }

        .data-table th {
            text-align: left;
            padding: 12px 16px;
            font-weight: 600;
            color: var(--text-secondary);
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 1px solid var(--border);
        }

        .data-table td {
            padding: 12px 16px;
            border-bottom: 1px solid var(--border);
            font-size: 14px;
        }

        .data-table tr:last-child td {
            border-bottom: none;
        }

        .data-table tr:hover {
            background: var(--background);
        }

        .status-badge {
            padding: 4px 8px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .status-available { background: rgba(16, 185, 129, 0.1); color: var(--success); }
        .status-active { background: rgba(37, 99, 235, 0.1); color: var(--primary); }
        .status-overdue { background: rgba(239, 68, 68, 0.1); color: var(--error); }
        .status-pending { background: rgba(245, 158, 11, 0.1); color: var(--warning); }

        /* Quick Actions */
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 16px;
            margin-bottom: 32px;
        }

        .action-btn {
            background: var(--surface);
            border: 2px dashed var(--border);
            border-radius: 12px;
            padding: 20px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            color: var(--text-primary);
        }

        .action-btn:hover {
            border-color: var(--primary);
            background: rgba(37, 99, 235, 0.05);
            transform: translateY(-2px);
        }

        .action-icon {
            width: 48px;
            height: 48px;
            background: var(--background);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 12px;
            font-size: 20px;
            color: var(--primary);
        }

        .action-label {
            font-weight: 600;
            font-size: 14px;
        }

        /* Responsive */
        @media (max-width: 1024px) {
            .content-grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 768px) {
            .stats-grid {
                grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
    Dashboard Overview
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
     <div class="quick-actions">
     <a href="#" class="action-btn">
         <div class="action-icon">
             <i class="fas fa-plus"></i>
         </div>
         <div class="action-label">Add New Book</div>
     </a>
     <a href="#" class="action-btn">
         <div class="action-icon">
             <i class="fas fa-user-plus"></i>
         </div>
         <div class="action-label">Register Member</div>
     </a>
     <a href="#" class="action-btn">
         <div class="action-icon">
             <i class="fas fa-hand-holding-usd"></i>
         </div>
         <div class="action-label">Issue Book</div>
     </a>
     <a href="#" class="action-btn">
         <div class="action-icon">
             <i class="fas fa-undo-alt"></i>
         </div>
         <div class="action-label">Process Return</div>
     </a>
 </div>

 <!-- Statistics Grid -->
 <div class="stats-grid">
     <div class="stat-card">
         <div class="stat-header">
             <div class="stat-icon icon-books">
                 <i class="fas fa-book"></i>
             </div>
             <div class="stat-info">
                 <div class="stat-value" id="totalBooks" runat="server">0</div>
                 <div class="stat-label">Total Books</div>
             </div>
             <div class="stat-change">+12%</div>
         </div>
     </div>

     <div class="stat-card">
         <div class="stat-header">
             <div class="stat-icon icon-members">
                 <i class="fas fa-users"></i>
             </div>
             <div class="stat-info">
                 <div class="stat-value" id="totalMembers" runat="server">0</div>
                 <div class="stat-label">Active Members</div>
             </div>
             <div class="stat-change">+5%</div>
         </div>
     </div>

     <div class="stat-card">
         <div class="stat-header">
             <div class="stat-icon icon-loans">
                 <i class="fas fa-exchange-alt"></i>
             </div>
             <div class="stat-info">
                 <div class="stat-value" id="activeLoans" runat="server">0</div>
                 <div class="stat-label">Active Loans</div>
             </div>
             <div class="stat-change">+8%</div>
         </div>
     </div>

     <div class="stat-card">
         <div class="stat-header">
             <div class="stat-icon icon-fines">
                 <i class="fas fa-money-bill-wave"></i>
             </div>
             <div class="stat-info">
                 <div class="stat-value" id="pendingFines" runat="server">$0</div>
                 <div class="stat-label">Pending Fines</div>
             </div>
             <div class="stat-change">-3%</div>
         </div>
     </div>

     <div class="stat-card">
         <div class="stat-header">
             <div class="stat-icon icon-authors">
                 <i class="fas fa-user-edit"></i>
             </div>
             <div class="stat-info">
                 <div class="stat-value" id="totalAuthors" runat="server">0</div>
                 <div class="stat-label">Authors</div>
             </div>
             <div class="stat-change">+2%</div>
         </div>
     </div>

     <div class="stat-card">
         <div class="stat-header">
             <div class="stat-icon icon-publishers">
                 <i class="fas fa-print"></i>
             </div>
             <div class="stat-info">
                 <div class="stat-value" id="totalPublishers" runat="server">0</div>
                 <div class="stat-label">Publishers</div>
             </div>
             <div class="stat-change">+1%</div>
         </div>
     </div>
 </div>

 <!-- Main Content Grid -->
 <div class="content-grid">
     <!-- Recent Loans Table -->
     <div class="card">
         <div class="card-header">
             <div class="card-title">Recent Book Loans</div>
             <div class="card-actions">
                 <button class="btn-icon">
                     <i class="fas fa-sync-alt"></i>
                 </button>
                 <button class="btn-icon">
                     <i class="fas fa-ellipsis-v"></i>
                 </button>
             </div>
         </div>
         <table class="data-table">
             <thead>
                 <tr>
                     <th>Member</th>
                     <th>Book</th>
                     <th>Due Date</th>
                     <th>Status</th>
                 </tr>
             </thead>
             <tbody id="recentLoansTable" runat="server">
                 <!-- Data will be populated from code-behind -->
             </tbody>
         </table>
     </div>

     <!-- Overdue Books -->
     <div class="card">
         <div class="card-header">
             <div class="card-title">Overdue Books</div>
             <div class="card-actions">
                 <button class="btn-icon">
                     <i class="fas fa-exclamation-triangle"></i>
                 </button>
             </div>
         </div>
         <table class="data-table">
             <thead>
                 <tr>
                     <th>Book</th>
                     <th>Member</th>
                     <th>Overdue Days</th>
                 </tr>
             </thead>
             <tbody id="overdueBooksTable" runat="server">
                 <!-- Data will be populated from code-behind -->
             </tbody>
         </table>
     </div>
 </div>

 <!-- Additional Content Grid -->
 <div class="content-grid">
     <!-- Recent Transactions -->
     <div class="card">
         <div class="card-header">
             <div class="card-title">Recent Transactions</div>
             <div class="card-actions">
                 <button class="btn-icon">
                     <i class="fas fa-list"></i>
                 </button>
             </div>
         </div>
         <table class="data-table">
             <thead>
                 <tr>
                     <th>Type</th>
                     <th>Amount</th>
                     <th>Date</th>
                     <th>Status</th>
                 </tr>
             </thead>
             <tbody id="recentTransactionsTable" runat="server">
                 <!-- Data will be populated from code-behind -->
             </tbody>
         </table>
     </div>

     <!-- System Alerts -->
     <div class="card">
         <div class="card-header">
             <div class="card-title">System Alerts</div>
             <div class="card-actions">
                 <button class="btn-icon">
                     <i class="fas fa-bell"></i>
                 </button>
             </div>
         </div>
         <div style="padding: 16px;">
             <div style="display: flex; align-items: center; gap: 12px; padding: 12px; background: rgba(245, 158, 11, 0.1); border-radius: 8px; margin-bottom: 12px;">
                 <i class="fas fa-exclamation-triangle" style="color: var(--warning);"></i>
                 <div>
                     <div style="font-weight: 600; font-size: 14px;">5 Books Due Tomorrow</div>
                     <div style="font-size: 12px; color: var(--text-secondary);">Send reminder notifications</div>
                 </div>
             </div>
             <div style="display: flex; align-items: center; gap: 12px; padding: 12px; background: rgba(239, 68, 68, 0.1); border-radius: 8px; margin-bottom: 12px;">
                 <i class="fas fa-exclamation-circle" style="color: var(--error);"></i>
                 <div>
                     <div style="font-weight: 600; font-size: 14px;">3 Overdue Books</div>
                     <div style="font-size: 12px; color: var(--text-secondary);">Take immediate action</div>
                 </div>
             </div>
             <div style="display: flex; align-items: center; gap: 12px; padding: 12px; background: rgba(16, 185, 129, 0.1); border-radius: 8px;">
                 <i class="fas fa-check-circle" style="color: var(--success);"></i>
                 <div>
                     <div style="font-weight: 600; font-size: 14px;">System Running Smoothly</div>
                     <div style="font-size: 12px; color: var(--text-secondary);">All services operational</div>
                 </div>
             </div>
         </div>
     </div>
 </div>
</asp:Content>
