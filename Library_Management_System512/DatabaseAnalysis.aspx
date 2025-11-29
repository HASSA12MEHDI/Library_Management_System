<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="DatabaseAnalysis.aspx.cs" Inherits="Library_Management_System512.DatabaseAnalysis" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <title>Database Analysis - Library Management System</title>
 <meta charset="UTF-8" />
 <meta name="viewport" content="width=device-width, initial-scale=1.0" />
 <style>
     * {
         margin: 0;
         padding: 0;
         box-sizing: border-box;
         font-family: 'Inter', 'Segoe UI', system-ui, -apple-system, sans-serif;
     }

     :root {
         --primary: #2563eb;
         --primary-dark: #1d4ed8;
         --primary-light: #3b82f6;
         --secondary: #64748b;
         --success: #10b981;
         --warning: #f59e0b;
         --error: #ef4444;
         --background: #f8fafc;
         --surface: #ffffff;
         --text-primary: #1e293b;
         --text-secondary: #64748b;
         --border: #e2e8f0;
         --shadow: 0 1px 3px 0 rgba(0, 0, 0, 0.1), 0 1px 2px 0 rgba(0, 0, 0, 0.06);
         --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
     }

     .analysis-container {
         display: flex;
         flex-direction: column;
         gap: 24px;
         padding: 24px;
     }

     .section-card {
         background: var(--surface);
         border-radius: 12px;
         padding: 24px;
         box-shadow: var(--shadow);
         border: 1px solid var(--border);
     }

     .section-title {
         font-size: 20px;
         font-weight: 700;
         color: var(--primary);
         margin-bottom: 20px;
         display: flex;
         align-items: center;
         gap: 10px;
     }

     .section-title i {
         font-size: 24px;
     }

     .metric-grid {
         display: grid;
         grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
         gap: 20px;
         margin-bottom: 24px;
     }

     .metric-card {
         background: var(--background);
         border-radius: 10px;
         padding: 20px;
         border-left: 4px solid var(--primary);
         transition: all 0.3s ease;
     }

     .metric-card:hover {
         transform: translateY(-3px);
         box-shadow: var(--shadow-lg);
     }

     .metric-label {
         font-size: 14px;
         color: var(--text-secondary);
         margin-bottom: 8px;
         font-weight: 500;
     }

     .metric-value {
         font-size: 32px;
         font-weight: 700;
         color: var(--text-primary);
         margin-bottom: 8px;
     }

     .metric-change {
         font-size: 14px;
         font-weight: 600;
         display: flex;
         align-items: center;
         gap: 5px;
     }

     .change-positive { color: var(--success); }
     .change-negative { color: var(--error); }
     .change-neutral { color: var(--text-secondary); }

     .data-table {
         width: 100%;
         border-collapse: collapse;
         margin-top: 16px;
     }

     .data-table th {
         background: var(--background);
         padding: 12px 16px;
         text-align: left;
         font-weight: 600;
         color: var(--text-secondary);
         font-size: 14px;
         border-bottom: 2px solid var(--border);
     }

     .data-table td {
         padding: 12px 16px;
         border-bottom: 1px solid var(--border);
         font-size: 14px;
     }

     .data-table tr:hover {
         background: var(--background);
     }

     .status-badge {
         padding: 4px 8px;
         border-radius: 20px;
         font-size: 12px;
         font-weight: 600;
         text-transform: uppercase;
         letter-spacing: 0.5px;
     }

     .status-active { background: rgba(37, 99, 235, 0.1); color: var(--primary); }
     .status-warning { background: rgba(245, 158, 11, 0.1); color: var(--warning); }
     .status-error { background: rgba(239, 68, 68, 0.1); color: var(--error); }

     .chart-container {
         height: 300px;
         margin: 20px 0;
         position: relative;
     }

     .tabs {
         display: flex;
         gap: 10px;
         margin-bottom: 20px;
         border-bottom: 2px solid var(--border);
     }

     .tab {
         padding: 10px 20px;
         background: none;
         border: none;
         color: var(--text-secondary);
         font-weight: 600;
         cursor: pointer;
         position: relative;
         transition: all 0.3s ease;
     }

     .tab:hover {
         color: var(--primary);
     }

     .tab.active {
         color: var(--primary);
         border-bottom: 2px solid var(--primary);
     }

     .tab-content {
         display: none;
     }

     .tab-content.active {
         display: block;
     }

     .field-grid {
         display: grid;
         grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
         gap: 16px;
     }

     .field-item {
         background: var(--background);
         padding: 16px;
         border-radius: 8px;
         border-left: 3px solid var(--primary);
     }

     .field-name {
         font-weight: 600;
         color: var(--text-primary);
         margin-bottom: 8px;
         font-size: 16px;
     }

     .field-details {
         font-size: 14px;
         color: var(--text-secondary);
         line-height: 1.5;
     }

     .field-type {
         display: inline-block;
         background: var(--primary);
         color: white;
         padding: 2px 8px;
         border-radius: 4px;
         font-size: 12px;
         margin-top: 5px;
     }

     .relationship-diagram {
         text-align: center;
         padding: 20px;
     }

     .rel-box {
         display: inline-block;
         background: var(--background);
         border: 2px solid var(--border);
         border-radius: 8px;
         padding: 12px 20px;
         margin: 10px;
         font-weight: 600;
         min-width: 120px;
     }

     .rel-arrow {
         font-size: 20px;
         color: var(--text-secondary);
         margin: 0 5px;
     }

     .recommendation-list {
         list-style: none;
         padding: 0;
     }

     .recommendation-item {
         background: var(--background);
         padding: 16px;
         margin-bottom: 12px;
         border-radius: 8px;
         border-left: 4px solid var(--warning);
         transition: all 0.3s ease;
     }

     .recommendation-item:hover {
         transform: translateX(5px);
     }

     .recommendation-title {
         font-weight: 600;
         color: var(--text-primary);
         margin-bottom: 8px;
         display: flex;
         align-items: center;
         gap: 8px;
     }

     .recommendation-priority {
         font-size: 11px;
         padding: 2px 6px;
         border-radius: 10px;
         font-weight: 600;
         text-transform: uppercase;
     }

     .priority-high { background: var(--error); color: white; }
     .priority-medium { background: var(--warning); color: white; }
     .priority-low { background: var(--success); color: white; }

     .recommendation-desc {
         font-size: 14px;
         color: var(--text-secondary);
         line-height: 1.5;
     }

     .table-selector {
         margin-bottom: 24px;
     }

     .table-selector select {
         padding: 10px 15px;
         border: 2px solid var(--border);
         border-radius: 8px;
         font-size: 16px;
         background: var(--surface);
         min-width: 200px;
     }

     .grid-container {
         display: grid;
         grid-template-columns: 1fr 1fr;
         gap: 24px;
     }

     @media (max-width: 1024px) {
         .grid-container {
             grid-template-columns: 1fr;
         }
     }

     @media (max-width: 768px) {
         .metric-grid {
             grid-template-columns: 1fr;
         }
         
         .field-grid {
             grid-template-columns: 1fr;
         }
     }
 </style>
 <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
   DatabaseAnalysis
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
     <div class="analysis-container">
     <!-- Database Overview -->
     <div class="section-card">
         <div class="section-title">
             <i class="fas fa-database"></i>
             Database Overview
         </div>
         
         <div class="metric-grid">
             <div class="metric-card">
                 <div class="metric-label">Total Tables</div>
                 <asp:Label ID="totalTables" runat="server" CssClass="metric-value" Text="15"></asp:Label>
                 <div class="metric-change change-neutral">
                     <i class="fas fa-minus"></i>
                     <span>No change</span>
                 </div>
             </div>
             <div class="metric-card">
                 <div class="metric-label">Total Records</div>
                 <asp:Label ID="totalRecords" runat="server" CssClass="metric-value" Text="0"></asp:Label>
                 <div class="metric-change change-positive">
                     <i class="fas fa-arrow-up"></i>
                     <span>+12.5%</span>
                 </div>
             </div>
             <div class="metric-card">
                 <div class="metric-label">Database Size</div>
                 <asp:Label ID="dbSize" runat="server" CssClass="metric-value" Text="0 MB"></asp:Label>
                 <div class="metric-change change-positive">
                     <i class="fas fa-arrow-up"></i>
                     <span>+5.2%</span>
                 </div>
             </div>
             <div class="metric-card">
                 <div class="metric-label">Last Backup</div>
                 <asp:Label ID="lastBackup" runat="server" CssClass="metric-value" Text="-"></asp:Label>
                 <div class="metric-change change-neutral">
                     <i class="fas fa-check"></i>
                     <span>Completed</span>
                 </div>
             </div>
         </div>
         
         <table class="data-table">
             <thead>
                 <tr>
                     <th>Table Name</th>
                     <th>Record Count</th>
                     <th>Status</th>
                     <th>Last Modified</th>
                 </tr>
             </thead>
             <tbody id="tableStatus" runat="server">
                 <!-- Populated from code-behind -->
             </tbody>
         </table>
     </div>
     
     <!-- Performance and Distribution -->
     <div class="grid-container">
         <div class="section-card">
             <div class="section-title">
                 <i class="fas fa-tachometer-alt"></i>
                 Performance Metrics
             </div>
             
             <div class="chart-container">
                 <canvas id="performanceChart"></canvas>
             </div>
             
             <div class="metric-grid">
                 <div class="metric-card">
                     <div class="metric-label">Avg Response Time</div>
                     <asp:Label ID="avgResponseTime" runat="server" CssClass="metric-value" Text="0ms"></asp:Label>
                     <div class="metric-change change-negative">
                         <i class="fas fa-arrow-up"></i>
                         <span>+8ms</span>
                     </div>
                 </div>
                 <div class="metric-card">
                     <div class="metric-label">Active Connections</div>
                     <asp:Label ID="activeConnections" runat="server" CssClass="metric-value" Text="0"></asp:Label>
                     <div class="metric-change change-positive">
                         <i class="fas fa-arrow-down"></i>
                         <span>-5</span>
                     </div>
                 </div>
             </div>
         </div>
         
         <div class="section-card">
             <div class="section-title">
                 <i class="fas fa-chart-pie"></i>
                 Data Distribution
             </div>
             
             <div class="chart-container">
                 <canvas id="distributionChart"></canvas>
             </div>
         </div>
     </div>
     
     <!-- Table Structure Analysis -->
     <div class="section-card">
         <div class="section-title">
             <i class="fas fa-table"></i>
             Table Structure Analysis
         </div>
         
         <div class="table-selector">
             <asp:DropDownList ID="ddlTables" runat="server" CssClass="table-selector" AutoPostBack="true" OnSelectedIndexChanged="DdlTablesSelectedIndexChanged">
                 <asp:ListItem Text="-- Select Table --" Value="" />
                 <asp:ListItem Text="Books" Value="Books" />
                 <asp:ListItem Text="Members" Value="Members" />
                 <asp:ListItem Text="Authors" Value="Authors" />
                 <asp:ListItem Text="Publishers" Value="Publishers" />
                 <asp:ListItem Text="Categories" Value="Categories" />
                 <asp:ListItem Text="BookCopies" Value="BookCopies" />
                 <asp:ListItem Text="Loans" Value="Loans" />
                 <asp:ListItem Text="Fines" Value="Fines" />
                 <asp:ListItem Text="Transactions" Value="Transactions" />
                 <asp:ListItem Text="Reservations" Value="Reservations" />
                 <asp:ListItem Text="BookAuthors" Value="BookAuthors" />
                 <asp:ListItem Text="Notifications" Value="Notifications" />
                 <asp:ListItem Text="Settings" Value="Settings" />
                 <asp:ListItem Text="Staff" Value="Staff" />
                 <asp:ListItem Text="AuditLog" Value="AuditLog" />
             </asp:DropDownList>
         </div>
         
         <asp:Panel ID="pnlTableDetails" runat="server" Visible="false">
             <div class="tabs">
                 <button type="button" class="tab active" onclick="showTab('structure')">Structure</button>
                 <button type="button" class="tab" onclick="showTab('relationships')">Relationships</button>
                 <button type="button" class="tab" onclick="showTab('data')">Sample Data</button>
             </div>
             
             <!-- Table Structure Tab -->
             <div id="structureTab" class="tab-content active">
                 <div class="field-grid" id="fieldList" runat="server">
                     <!-- Populated from code-behind -->
                 </div>
             </div>
             
             <!-- Relationships Tab -->
             <div id="relationshipsTab" class="tab-content">
                 <div class="relationship-diagram" id="relationshipDiagram" runat="server">
                     <!-- Populated from code-behind -->
                 </div>
             </div>
             
             <!-- Sample Data Tab -->
             <div id="dataTab" class="tab-content">
                 <asp:GridView ID="gvSampleData" runat="server" CssClass="data-table" AutoGenerateColumns="true" AllowPaging="false" PageSize="5">
                     <HeaderStyle CssClass="table-header" />
                     <RowStyle CssClass="table-row" />
                     <AlternatingRowStyle CssClass="table-row-alt" />
                     <EmptyDataTemplate>
                         <p>No records found in this table.</p>
                     </EmptyDataTemplate>
                 </asp:GridView>
             </div>
         </asp:Panel>
     </div>
     
     <!-- Recommendations -->
     <div class="section-card">
         <div class="section-title">
             <i class="fas fa-lightbulb"></i>
             System Recommendations
         </div>
         
         <ul class="recommendation-list" id="recommendations" runat="server">
             <!-- Populated from code-behind -->
         </ul>
     </div>
 </div>
 
 <script>
     // Tab switching functionality
     function showTab(tabName) {
         // Hide all tabs
         const tabs = document.querySelectorAll('.tab-content');
         tabs.forEach(tab => tab.classList.remove('active'));

         // Hide all tab buttons
         const tabButtons = document.querySelectorAll('.tab');
         tabButtons.forEach(btn => btn.classList.remove('active'));

         // Show selected tab
         document.getElementById(tabName + 'Tab').classList.add('active');

         // Activate selected button
         event.target.classList.add('active');
     }

     // Performance Chart
     document.addEventListener('DOMContentLoaded', function () {
         const performanceCtx = document.getElementById('performanceChart').getContext('2d');
         new Chart(performanceCtx, {
             type: 'line',
             data: {
                 labels: ['00:00', '04:00', '08:00', '12:00', '16:00', '20:00'],
                 datasets: [{
                     label: 'Query Response Time (ms)',
                     data: [120, 115, 125, 140, 130, 110],
                     borderColor: '#2563eb',
                     backgroundColor: 'rgba(37, 99, 235, 0.1)',
                     tension: 0.4
                 }]
             },
             options: {
                 responsive: true,
                 maintainAspectRatio: false,
                 plugins: {
                     legend: {
                         display: false
                     }
                 },
                 scales: {
                     y: {
                         beginAtZero: true
                     }
                 }
             }
         });

         // Distribution Chart
         const distributionCtx = document.getElementById('distributionChart').getContext('2d');
         new Chart(distributionCtx, {
             type: 'doughnut',
             data: {
                 labels: ['Books', 'Members', 'Loans', 'Transactions'],
                 datasets: [{
                     data: [35, 25, 25, 15],
                     backgroundColor: [
                         '#2563eb',
                         '#10b981',
                         '#f59e0b',
                         '#ef4444'
                     ]
                 }]
             },
             options: {
                 responsive: true,
                 maintainAspectRatio: false,
                 plugins: {
                     legend: {
                         position: 'bottom'
                     }
                 }
             }
         });
     });
 </script>
</asp:Content>
