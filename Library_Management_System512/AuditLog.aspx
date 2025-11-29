<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AuditLog.aspx.cs" Inherits="Library_Management_System512.AuditLog" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .audit-container {
            background: var(--surface);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 24px;
            margin-bottom: 24px;
        }
        
        .audit-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            padding-bottom: 16px;
            border-bottom: 1px solid var(--border);
        }
        
        .audit-title {
            font-size: 20px;
            font-weight: 600;
            color: var(--text-primary);
        }
        
        .filters-container {
            background: rgba(37, 99, 235, 0.02);
            border: 1px solid var(--border);
            border-radius: 8px;
            padding: 16px;
            margin-bottom: 20px;
        }
        
        .filter-row {
            display: flex;
            gap: 16px;
            align-items: end;
            flex-wrap: wrap;
        }
        
        .filter-group {
            flex: 1;
            min-width: 200px;
        }
        
        .filter-label {
            display: block;
            margin-bottom: 6px;
            font-weight: 500;
            font-size: 14px;
            color: var(--text-primary);
        }
        
        .filter-control {
            width: 100%;
            padding: 8px 12px;
            border: 1px solid var(--border);
            border-radius: 6px;
            font-size: 14px;
            background: white;
        }
        
        .btn-filter {
            background: var(--primary);
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.2s ease;
            height: 36px;
        }
        
        .btn-filter:hover {
            background: var(--primary-dark);
        }
        
        .btn-reset {
            background: var(--secondary);
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.2s ease;
            height: 36px;
        }
        
        .btn-reset:hover {
            background: #475569;
        }
        
        .audit-grid {
            width: 100%;
            border-collapse: collapse;
            font-size: 14px;
        }
        
        .audit-grid th {
            background: rgba(37, 99, 235, 0.05);
            padding: 12px 16px;
            text-align: left;
            font-weight: 600;
            color: var(--text-primary);
            border-bottom: 1px solid var(--border);
            white-space: nowrap;
        }
        
        .audit-grid td {
            padding: 12px 16px;
            border-bottom: 1px solid var(--border);
            vertical-align: top;
        }
        
        .audit-grid tr:hover {
            background: rgba(37, 99, 235, 0.02);
        }
        
        .action-badge {
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
        }
        
        .action-insert {
            background: rgba(16, 185, 129, 0.1);
            color: var(--success);
        }
        
        .action-update {
            background: rgba(245, 158, 11, 0.1);
            color: #d97706;
        }
        
        .action-delete {
            background: rgba(239, 68, 68, 0.1);
            color: var(--error);
        }
        
        .details-panel {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding: 16px;
            margin-top: 16px;
        }
        
        .details-header {
            font-weight: 600;
            margin-bottom: 8px;
            color: var(--text-primary);
        }
        
        .values-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }
        
        .values-box {
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 6px;
            padding: 12px;
        }
        
        .values-title {
            font-weight: 600;
            font-size: 12px;
            text-transform: uppercase;
            color: var(--text-secondary);
            margin-bottom: 8px;
        }
        
        .values-content {
            font-family: 'Courier New', monospace;
            font-size: 12px;
            white-space: pre-wrap;
            word-break: break-all;
            max-height: 200px;
            overflow-y: auto;
        }
        
        .empty-state {
            text-align: center;
            padding: 40px 20px;
            color: var(--text-secondary);
        }
        
        .empty-state i {
            font-size: 48px;
            margin-bottom: 16px;
            opacity: 0.5;
        }
        
        .pagination-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-top: 16px;
            padding: 12px 0;
            border-top: 1px solid var(--border);
        }
        
        .summary-text {
            font-size: 14px;
            color: var(--text-secondary);
        }
        
        .export-buttons {
            display: flex;
            gap: 8px;
        }
        
        .btn-export {
            background: var(--success);
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 4px;
            font-size: 12px;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        
        .btn-export:hover {
            background: #059669;
        }
        
        @media (max-width: 768px) {
            .filter-row {
                flex-direction: column;
            }
            
            .filter-group {
                min-width: 100%;
            }
            
            .values-container {
                grid-template-columns: 1fr;
            }
            
            .audit-grid {
                font-size: 12px;
            }
            
            .audit-grid th,
            .audit-grid td {
                padding: 8px 12px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
    Audit Log
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
    <div class="audit-container">
        <div class="audit-header">
            <h3 class="audit-title">System Audit Trail</h3>
            <div class="export-buttons">
                <asp:Button ID="btnExportCSV" runat="server" Text="Export CSV" CssClass="btn-export" OnClick="btnExportCSV_Click" />
                <asp:Button ID="btnExportPDF" runat="server" Text="Export PDF" CssClass="btn-export" OnClick="btnExportPDF_Click" />
            </div>
        </div>
        
        <div id="notificationDiv" class="notification" runat="server"></div>
        
        <!-- Filters Section -->
        <div class="filters-container">
            <div class="filter-row">
                <div class="filter-group">
                    <label class="filter-label">Table Name</label>
                    <asp:DropDownList ID="ddlTableName" runat="server" CssClass="filter-control">
                        <asp:ListItem Text="All Tables" Value=""></asp:ListItem>
                        <asp:ListItem Text="Books" Value="Books"></asp:ListItem>
                        <asp:ListItem Text="Users" Value="Users"></asp:ListItem>
                        <asp:ListItem Text="Settings" Value="Settings"></asp:ListItem>
                        <asp:ListItem Text="Transactions" Value="Transactions"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                
                <div class="filter-group">
                    <label class="filter-label">Action Type</label>
                    <asp:DropDownList ID="ddlAction" runat="server" CssClass="filter-control">
                        <asp:ListItem Text="All Actions" Value=""></asp:ListItem>
                        <asp:ListItem Text="INSERT" Value="INSERT"></asp:ListItem>
                        <asp:ListItem Text="UPDATE" Value="UPDATE"></asp:ListItem>
                        <asp:ListItem Text="DELETE" Value="DELETE"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                
                <div class="filter-group">
                    <label class="filter-label">Date From</label>
                    <asp:TextBox ID="txtDateFrom" runat="server" CssClass="filter-control" TextMode="Date"></asp:TextBox>
                </div>
                
                <div class="filter-group">
                    <label class="filter-label">Date To</label>
                    <asp:TextBox ID="txtDateTo" runat="server" CssClass="filter-control" TextMode="Date"></asp:TextBox>
                </div>
                
                <div class="filter-group">
                    <label class="filter-label">Changed By</label>
                    <asp:TextBox ID="txtChangedBy" runat="server" CssClass="filter-control" placeholder="Username"></asp:TextBox>
                </div>
                
                <div style="display: flex; gap: 8px;">
                    <asp:Button ID="btnFilter" runat="server" Text="Apply Filters" CssClass="btn-filter" OnClick="btnFilter_Click" />
                    <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn-reset" OnClick="btnReset_Click" />
                </div>
            </div>
        </div>
        
        <!-- Audit Log Grid -->
        <asp:GridView ID="gvAuditLog" runat="server" AutoGenerateColumns="False" CssClass="audit-grid" 
            AllowPaging="True" PageSize="15" OnPageIndexChanging="gvAuditLog_PageIndexChanging"
            OnRowDataBound="gvAuditLog_RowDataBound" ShowHeaderWhenEmpty="True">
            <Columns>
                <asp:TemplateField HeaderText="Log ID" SortExpression="LogID">
                    <ItemTemplate>
                        <asp:Label ID="lblLogID" runat="server" Text='<%# Eval("LogID") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="Table" SortExpression="TableName">
                    <ItemTemplate>
                        <asp:Label ID="lblTableName" runat="server" Text='<%# Eval("TableName") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="Record ID" SortExpression="RecordID">
                    <ItemTemplate>
                        <asp:Label ID="lblRecordID" runat="server" Text='<%# Eval("RecordID") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="Action" SortExpression="Action">
                    <ItemTemplate>
                        <span class='action-badge action-<%# Eval("Action").ToString().ToLower() %>'>
                            <%# Eval("Action") %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="Changed By" SortExpression="ChangedBy">
                    <ItemTemplate>
                        <asp:Label ID="lblChangedBy" runat="server" Text='<%# Eval("ChangedBy") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="Date/Time" SortExpression="ChangedDate">
                    <ItemTemplate>
                        <asp:Label ID="lblChangedDate" runat="server" 
                            Text='<%# Eval("ChangedDate", "{0:yyyy-MM-dd HH:mm}") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="IP Address" SortExpression="IPAddress">
                    <ItemTemplate>
                        <asp:Label ID="lblIPAddress" runat="server" Text='<%# Eval("IPAddress") %>'></asp:Label>
                    </ItemTemplate>
                </asp:TemplateField>
                
                <asp:TemplateField HeaderText="Details">
                    <ItemTemplate>
                        <asp:LinkButton ID="lnkShowDetails" runat="server" Text="View Details" 
                            CssClass="btn-edit" CommandArgument='<%# Eval("LogID") %>' 
                            OnClick="lnkShowDetails_Click"></asp:LinkButton>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            
            <EmptyDataTemplate>
                <div class="empty-state">
                    <i class="fas fa-search"></i>
                    <h4>No audit records found</h4>
                    <p>No system changes match your current filters.</p>
                </div>
            </EmptyDataTemplate>
            
            <PagerStyle CssClass="pagination" HorizontalAlign="Center" />
        </asp:GridView>
        
        <!-- Pagination Summary -->
        <div class="pagination-container">
            <div class="summary-text">
                <asp:Label ID="lblSummary" runat="server"></asp:Label>
            </div>
            <div>
                <!-- GridView pager will appear here automatically -->
            </div>
        </div>
        
        <!-- Details Modal -->
        <div id="detailsModal" class="modal" runat="server" style="display: none;">
            <div class="modal-content" style="max-width: 900px;">
                <div class="modal-header">
                    <h4 class="modal-title">Audit Log Details</h4>
                    <span class="close" onclick="closeDetailsModal()">&times;</span>
                </div>
                
                <div class="details-panel">
                    <div class="details-header">Change Information</div>
                    <table style="width: 100%; font-size: 14px;">
                        <tr>
                            <td style="width: 120px; font-weight: 500;">Log ID:</td>
                            <td><asp:Label ID="lblDetailLogID" runat="server"></asp:Label></td>
                            <td style="width: 120px; font-weight: 500;">Table:</td>
                            <td><asp:Label ID="lblDetailTable" runat="server"></asp:Label></td>
                        </tr>
                        <tr>
                            <td style="font-weight: 500;">Record ID:</td>
                            <td><asp:Label ID="lblDetailRecordID" runat="server"></asp:Label></td>
                            <td style="font-weight: 500;">Action:</td>
                            <td><asp:Label ID="lblDetailAction" runat="server"></asp:Label></td>
                        </tr>
                        <tr>
                            <td style="font-weight: 500;">Changed By:</td>
                            <td><asp:Label ID="lblDetailChangedBy" runat="server"></asp:Label></td>
                            <td style="font-weight: 500;">Date/Time:</td>
                            <td><asp:Label ID="lblDetailChangedDate" runat="server"></asp:Label></td>
                        </tr>
                        <tr>
                            <td style="font-weight: 500;">IP Address:</td>
                            <td><asp:Label ID="lblDetailIP" runat="server"></asp:Label></td>
                            <td style="font-weight: 500;">User Agent:</td>
                            <td><asp:Label ID="lblDetailUserAgent" runat="server"></asp:Label></td>
                        </tr>
                    </table>
                    
                    <div style="margin-top: 20px;">
                        <div class="details-header">Change Values</div>
                        <div class="values-container">
                            <div class="values-box">
                                <div class="values-title">Old Values</div>
                                <div class="values-content">
                                    <asp:Label ID="lblOldValues" runat="server"></asp:Label>
                                </div>
                            </div>
                            <div class="values-box">
                                <div class="values-title">New Values</div>
                                <div class="values-content">
                                    <asp:Label ID="lblNewValues" runat="server"></asp:Label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="form-actions">
                    <button type="button" class="btn-cancel" onclick="closeDetailsModal()">Close</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        function showDetailsModal() {
            document.getElementById('<%= detailsModal.ClientID %>').style.display = 'block';
        }

        function closeDetailsModal() {
            document.getElementById('<%= detailsModal.ClientID %>').style.display = 'none';
        }

        // Close modal when clicking outside
        window.onclick = function (event) {
            var modal = document.getElementById('<%= detailsModal.ClientID %>');
            if (event.target == modal) {
                closeDetailsModal();
            }
        }
    </script>
</asp:Content>