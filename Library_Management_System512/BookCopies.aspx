<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="BookCopies.aspx.cs" Inherits="Library_Management_System512.BookCopies" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
       <style>
       :root {
           --primary: #4f46e5;
           --primary-dark: #3730a3;
           --primary-light: #818cf8;
           --secondary: #64748b;
           --success: #10b981;
           --warning: #f59e0b;
           --error: #ef4444;
           --background: #f1f5f9;
           --surface: #ffffff;
           --text-primary: #1e293b;
           --text-secondary: #64748b;
           --border: #e2e8f0;
           --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
           --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
           --gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
       }

       body {
           background-color: var(--background);
       }

       .book-copies-container {
           padding: 24px;
           max-width: 1400px;
           margin: 0 auto;
       }

       .page-header {
           display: flex;
           justify-content: space-between;
           align-items: center;
           margin-bottom: 30px;
           padding: 20px;
           background: var(--gradient);
           border-radius: 16px;
           color: white;
           box-shadow: var(--shadow-lg);
       }

       .page-title {
           font-size: 32px;
           font-weight: 700;
           display: flex;
           align-items: center;
           gap: 12px;
       }

       .page-title i {
           font-size: 36px;
       }

       .btn {
           padding: 12px 24px;
           border: none;
           border-radius: 10px;
           font-size: 16px;
           font-weight: 600;
           cursor: pointer;
           transition: all 0.3s ease;
           display: inline-flex;
           align-items: center;
           gap: 8px;
           box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
       }

       .btn-primary {
           background: white;
           color: var(--primary);
       }

       .btn-primary:hover {
           transform: translateY(-2px);
           box-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1);
       }

       .btn-secondary {
           background: rgba(255, 255, 255, 0.2);
           color: white;
           backdrop-filter: blur(4px);
       }

       .btn-secondary:hover {
           background: rgba(255, 255, 255, 0.3);
       }

       .btn-success {
           background: var(--success);
           color: white;
       }

       .btn-success:hover {
           background: #059669;
           transform: translateY(-2px);
       }

       .stats-container {
           display: grid;
           grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
           gap: 24px;
           margin-bottom: 30px;
       }

       .stat-card {
           background: var(--surface);
           border-radius: 16px;
           padding: 24px;
           box-shadow: var(--shadow);
           transition: all 0.3s ease;
           position: relative;
           overflow: hidden;
       }

       .stat-card::before {
           content: '';
           position: absolute;
           top: 0;
           left: 0;
           width: 6px;
           height: 100%;
       }

       .stat-card:nth-child(1)::before {
           background: var(--primary);
       }

       .stat-card:nth-child(2)::before {
           background: var(--success);
       }

       .stat-card:nth-child(3)::before {
           background: var(--warning);
       }

       .stat-card:nth-child(4)::before {
           background: var(--error);
       }

       .stat-card:hover {
           transform: translateY(-5px);
           box-shadow: var(--shadow-lg);
       }

       .stat-header {
           display: flex;
           align-items: center;
           gap: 16px;
           margin-bottom: 16px;
       }

       .stat-icon {
           width: 60px;
           height: 60px;
           border-radius: 12px;
           display: flex;
           align-items: center;
           justify-content: center;
           font-size: 24px;
           color: white;
       }

       .stat-card:nth-child(1) .stat-icon {
           background: var(--primary);
       }

       .stat-card:nth-child(2) .stat-icon {
           background: var(--success);
       }

       .stat-card:nth-child(3) .stat-icon {
           background: var(--warning);
       }

       .stat-card:nth-child(4) .stat-icon {
           background: var(--error);
       }

       .stat-value {
           font-size: 36px;
           font-weight: 700;
           margin-bottom: 8px;
           color: var(--text-primary);
       }

       .stat-label {
           font-size: 16px;
           color: var(--text-secondary);
           font-weight: 500;
       }

       /* Add New Copy Section */
       .add-copy-section {
           background: var(--surface);
           border-radius: 16px;
           padding: 24px;
           margin-bottom: 30px;
           box-shadow: var(--shadow);
           border: 2px solid var(--primary);
           position: relative;
       }

       .add-copy-section::before {
           content: '';
           position: absolute;
           top: -2px;
           left: -2px;
           right: -2px;
           bottom: -2px;
           background: var(--gradient);
           border-radius: 16px;
           z-index: -1;
       }

       .add-copy-header {
           display: flex;
           align-items: center;
           gap: 12px;
           margin-bottom: 24px;
           padding-bottom: 16px;
           border-bottom: 2px solid var(--border);
       }

       .add-copy-title {
           font-size: 24px;
           font-weight: 700;
           color: var(--primary);
           display: flex;
           align-items: center;
           gap: 10px;
       }

       .add-copy-title i {
           font-size: 28px;
       }

       .form-grid {
           display: grid;
           grid-template-columns: repeat(2, 1fr);
           gap: 20px;
       }

       .form-group {
           display: flex;
           flex-direction: column;
           gap: 8px;
       }

       .form-group.full-width {
           grid-column: span 2;
       }

       .form-group label {
           font-size: 14px;
           font-weight: 600;
           color: var(--text-primary);
           display: flex;
           align-items: center;
           gap: 6px;
       }

       .form-group label i {
           color: var(--primary);
           font-size: 16px;
       }

       .form-group input,
       .form-group select,
       .form-group textarea {
           padding: 12px 16px;
           border: 2px solid var(--border);
           border-radius: 10px;
           font-size: 15px;
           transition: all 0.3s ease;
       }

       .form-group textarea {
           resize: vertical;
           min-height: 100px;
       }

       .form-group input:focus,
       .form-group select:focus,
       .form-group textarea:focus {
           outline: none;
           border-color: var(--primary);
           box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
       }

       .form-actions {
           display: flex;
           gap: 12px;
           margin-top: 20px;
           padding-top: 20px;
           border-top: 2px solid var(--border);
       }

       .search-section {
           background: var(--surface);
           border-radius: 16px;
           padding: 24px;
           margin-bottom: 30px;
           box-shadow: var(--shadow);
       }

       .search-grid {
           display: grid;
           grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
           gap: 20px;
           margin-bottom: 20px;
       }

       .search-group {
           display: flex;
           flex-direction: column;
           gap: 8px;
       }

       .search-group label {
           font-size: 14px;
           font-weight: 600;
           color: var(--text-primary);
           display: flex;
           align-items: center;
           gap: 6px;
       }

       .search-group label i {
           color: var(--primary);
           font-size: 16px;
       }

       .search-group input,
       .search-group select {
           padding: 12px 16px;
           border: 2px solid var(--border);
           border-radius: 10px;
           font-size: 15px;
           transition: all 0.3s ease;
           background-color: var(--surface);
       }

       .search-group input:focus,
       .search-group select:focus {
           outline: none;
           border-color: var(--primary);
           box-shadow: 0 0 0 3px rgba(79, 70, 229, 0.1);
       }

       .btn-group {
           display: flex;
           gap: 12px;
           flex-wrap: wrap;
       }

       .view-toggle {
           display: flex;
           gap: 8px;
           margin-bottom: 24px;
           background: var(--surface);
           padding: 6px;
           border-radius: 12px;
           box-shadow: var(--shadow);
           width: fit-content;
       }

       .toggle-btn {
           padding: 10px 20px;
           border: none;
           border-radius: 8px;
           cursor: pointer;
           transition: all 0.3s ease;
           font-weight: 500;
           color: var(--text-secondary);
           background: transparent;
       }

       .toggle-btn.active {
           background: var(--primary);
           color: white;
           box-shadow: 0 4px 6px -1px rgba(79, 70, 229, 0.3);
       }

       .data-table {
           background: var(--surface);
           border-radius: 16px;
           overflow: hidden;
           box-shadow: var(--shadow);
           margin-bottom: 30px;
       }

       .table-header {
           padding: 20px 24px;
           border-bottom: 1px solid var(--border);
           display: flex;
           justify-content: space-between;
           align-items: center;
       }

       .table-title {
           font-size: 20px;
           font-weight: 600;
           color: var(--text-primary);
       }

       .table-container {
           overflow-x: auto;
       }

       .table {
           width: 100%;
           border-collapse: collapse;
       }

       .table th {
           background: #f8fafc;
           padding: 16px;
           text-align: left;
           font-weight: 600;
           font-size: 14px;
           color: var(--text-secondary);
           border-bottom: 1px solid var(--border);
       }

       .table td {
           padding: 16px;
           border-bottom: 1px solid var(--border);
           font-size: 15px;
           color: var(--text-primary);
       }

       .table tr:hover {
           background: #f8fafc;
       }

       .action-buttons {
           display: flex;
           gap: 8px;
       }

       .btn-icon {
           width: 36px;
           height: 36px;
           border: none;
           border-radius: 8px;
           cursor: pointer;
           display: flex;
           align-items: center;
           justify-content: center;
           transition: all 0.3s ease;
       }

       .btn-edit {
           background: rgba(79, 70, 229, 0.1);
           color: var(--primary);
       }

       .btn-edit:hover {
           background: var(--primary);
           color: white;
           transform: scale(1.1);
       }

       .btn-delete {
           background: rgba(239, 68, 68, 0.1);
           color: var(--error);
       }

       .btn-delete:hover {
           background: var(--error);
           color: white;
           transform: scale(1.1);
       }

       .copy-card {
           background: var(--surface);
           border-radius: 16px;
           padding: 24px;
           box-shadow: var(--shadow);
           transition: all 0.3s ease;
           margin-bottom: 20px;
           position: relative;
           overflow: hidden;
       }

       .copy-card::before {
           content: '';
           position: absolute;
           top: 0;
           left: 0;
           width: 6px;
           height: 100%;
           background: var(--primary);
       }

       .copy-card:hover {
           transform: translateY(-5px);
           box-shadow: var(--shadow-lg);
       }

       .copy-header {
           display: flex;
           justify-content: space-between;
           align-items: center;
           margin-bottom: 20px;
       }

       .copy-title {
           font-size: 20px;
           font-weight: 700;
           color: var(--text-primary);
           display: flex;
           align-items: center;
           gap: 10px;
       }

       .copy-title i {
           color: var(--primary);
           font-size: 24px;
       }

       .copy-badges {
           display: flex;
           gap: 8px;
           flex-wrap: wrap;
       }

       .copy-details {
           display: grid;
           grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
           gap: 16px;
           margin-bottom: 20px;
       }

       .detail-item {
           display: flex;
           flex-direction: column;
           gap: 6px;
       }

       .detail-label {
           font-size: 13px;
           color: var(--text-secondary);
           font-weight: 600;
           display: flex;
           align-items: center;
           gap: 6px;
       }

       .detail-label i {
           color: var(--primary);
           font-size: 14px;
       }

       .detail-value {
           font-size: 15px;
           color: var(--text-primary);
           font-weight: 500;
       }

       .copy-actions {
           display: flex;
           gap: 12px;
           margin-top: 16px;
       }

       .status-badge {
           padding: 6px 12px;
           border-radius: 20px;
           font-size: 12px;
           font-weight: 600;
           text-transform: uppercase;
           letter-spacing: 0.5px;
       }

       .status-available {
           background: rgba(16, 185, 129, 0.1);
           color: var(--success);
       }

       .status-checked-out {
           background: rgba(245, 158, 11, 0.1);
           color: var(--warning);
       }

       .status-damaged {
           background: rgba(239, 68, 68, 0.1);
           color: var(--error);
       }

       .status-lost {
           background: rgba(100, 116, 139, 0.1);
           color: var(--secondary);
       }

       .status-maintenance {
           background: rgba(139, 92, 246, 0.1);
           color: #8b5cf6;
       }

       .condition-badge {
           padding: 6px 12px;
           border-radius: 20px;
           font-size: 12px;
           font-weight: 600;
           text-transform: uppercase;
           letter-spacing: 0.5px;
       }

       .condition-excellent {
           background: rgba(16, 185, 129, 0.1);
           color: var(--success);
       }

       .condition-good {
           background: rgba(79, 70, 229, 0.1);
           color: var(--primary);
       }

       .condition-fair {
           background: rgba(245, 158, 11, 0.1);
           color: var(--warning);
       }

       .condition-poor {
           background: rgba(239, 68, 68, 0.1);
           color: var(--error);
       }

       .condition-damaged {
           background: rgba(100, 116, 139, 0.1);
           color: var(--secondary);
       }

       .modal {
           display: none;
           position: fixed;
           top: 0;
           left: 0;
           width: 100%;
           height: 100%;
           background: rgba(0, 0, 0, 0.5);
           z-index: 2000;
           align-items: center;
           justify-content: center;
       }

       .modal.active {
           display: flex;
       }

       .modal-content {
           background: var(--surface);
           border-radius: 16px;
           width: 90%;
           max-width: 500px;
           max-height: 90vh;
           overflow-y: auto;
           box-shadow: var(--shadow-lg);
       }

       .modal-header {
           padding: 24px;
           border-bottom: 1px solid var(--border);
           display: flex;
           justify-content: space-between;
           align-items: center;
           background: var(--gradient);
           color: white;
           border-radius: 16px 16px 0 0;
       }

       .modal-title {
           font-size: 22px;
           font-weight: 600;
       }

       .modal-close {
           width: 36px;
           height: 36px;
           border: none;
           background: rgba(255, 255, 255, 0.2);
           font-size: 20px;
           cursor: pointer;
           color: white;
           border-radius: 50%;
           display: flex;
           align-items: center;
           justify-content: center;
           transition: all 0.3s ease;
       }

       .modal-close:hover {
           background: rgba(255, 255, 255, 0.3);
           transform: rotate(90deg);
       }

       .modal-body {
           padding: 24px;
       }

       .modal-footer {
           padding: 24px;
           border-top: 1px solid var(--border);
           display: flex;
           justify-content: flex-end;
           gap: 12px;
       }

       .toast {
           position: fixed;
           bottom: 30px;
           right: 30px;
           padding: 16px 24px;
           border-radius: 12px;
           color: white;
           font-weight: 500;
           box-shadow: var(--shadow-lg);
           transform: translateY(100px);
           opacity: 0;
           transition: all 0.3s ease;
           z-index: 3000;
           display: flex;
           align-items: center;
           gap: 12px;
       }

       .toast.show {
           transform: translateY(0);
           opacity: 1;
       }

       .toast.success {
           background: var(--success);
       }

       .toast.error {
           background: var(--error);
       }

       .toast.warning {
           background: var(--warning);
       }

       .toast.info {
           background: var(--primary);
       }

       .pagination {
           display: flex;
           justify-content: center;
           gap: 8px;
           margin-top: 20px;
       }

       .page-btn {
           padding: 8px 16px;
           background: var(--surface);
           border: 1px solid var(--border);
           border-radius: 8px;
           cursor: pointer;
           transition: all 0.3s ease;
           font-weight: 500;
       }

       .page-btn.active {
           background: var(--primary);
           color: white;
           border-color: var(--primary);
       }

       .page-btn:hover:not(.active) {
           background: var(--background);
       }

       @media (max-width: 768px) {
           .form-grid {
               grid-template-columns: 1fr;
           }
           
           .form-group.full-width {
               grid-column: span 1;
           }
           
           .stats-container {
               grid-template-columns: repeat(2, 1fr);
           }
           
           .search-grid {
               grid-template-columns: 1fr;
           }
           
           .copy-details {
               grid-template-columns: 1fr;
           }
           
           .page-header {
               flex-direction: column;
               gap: 16px;
               text-align: center;
           }
       }
   </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
    Book Copies Management
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
    <div class="book-copies-container">
        <div class="page-header">
            <h1 class="page-title">
                <i class="fas fa-copy"></i>
                Book Copies Management
            </h1>
            <div class="btn-group">
                <asp:Button ID="btnExport" runat="server" Text="Export CSV" CssClass="btn btn-secondary" OnClick="btnExport_Click" />
            </div>
        </div>

        <!-- Add New Copy Section -->
        <div class="add-copy-section">
            <div class="add-copy-header">
                <h2 class="add-copy-title">
                    <i class="fas fa-plus-circle"></i>
                    Add New Book Copy
                </h2>
            </div>
            <div class="form-grid">
                <div class="form-group">
                    <label>
                        <i class="fas fa-book"></i>
                        Book *
                    </label>
                    <asp:DropDownList ID="ddlBookModal" runat="server"></asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>
                        <i class="fas fa-barcode"></i>
                        Barcode *
                    </label>
                    <asp:TextBox ID="txtBarcode" runat="server" required></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>
                        <i class="fas fa-hashtag"></i>
                        Copy Number *
                    </label>
                    <asp:TextBox ID="txtCopyNumber" runat="server" TextMode="Number" required></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>
                        <i class="fas fa-calendar"></i>
                        Acquisition Date *
                    </label>
                    <asp:TextBox ID="txtAcquisitionDate" runat="server" TextMode="Date" required></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>
                        <i class="fas fa-dollar-sign"></i>
                        Acquisition Price ($) *
                    </label>
                    <asp:TextBox ID="txtAcquisitionPrice" runat="server" TextMode="Number" step="0.01" required></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>
                        <i class="fas fa-heart"></i>
                        Condition *
                    </label>
                    <asp:DropDownList ID="ddlConditionModal" runat="server">
                        <asp:ListItem Text="Excellent" Value="Excellent"></asp:ListItem>
                        <asp:ListItem Text="Good" Value="Good" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Fair" Value="Fair"></asp:ListItem>
                        <asp:ListItem Text="Poor" Value="Poor"></asp:ListItem>
                        <asp:ListItem Text="Damaged" Value="Damaged"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group">
                    <label>
                        <i class="fas fa-info-circle"></i>
                        Current Status *
                    </label>
                    <asp:DropDownList ID="ddlStatusModal" runat="server">
                        <asp:ListItem Text="Available" Value="Available" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Checked Out" Value="Checked Out"></asp:ListItem>
                        <asp:ListItem Text="Under Maintenance" Value="Under Maintenance"></asp:ListItem>
                        <asp:ListItem Text="Damaged" Value="Damaged"></asp:ListItem>
                        <asp:ListItem Text="Lost" Value="Lost"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="form-group full-width">
                    <label>
                        <i class="fas fa-sticky-note"></i>
                        Notes
                    </label>
                    <asp:TextBox ID="txtNotes" runat="server" TextMode="MultiLine" Rows="4"></asp:TextBox>
                </div>
            </div>
            <div class="form-actions">
                <asp:Button ID="btnSave" runat="server" Text="Save Copy" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                <asp:Button ID="btnClearForm" runat="server" Text="Clear Form" CssClass="btn btn-secondary" OnClick="btnClearForm_Click" />
            </div>
        </div>

        <div class="stats-container">
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon">
                        <i class="fas fa-layer-group"></i>
                    </div>
                    <div>
                        <div class="stat-value" id="totalCopies" runat="server">0</div>
                        <div class="stat-label">Total Copies</div>
                    </div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <div>
                        <div class="stat-value" id="availableCopies" runat="server">0</div>
                        <div class="stat-label">Available</div>
                    </div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon">
                        <i class="fas fa-hand-holding"></i>
                    </div>
                    <div>
                        <div class="stat-value" id="checkedOutCopies" runat="server">0</div>
                        <div class="stat-label">Checked Out</div>
                    </div>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-header">
                    <div class="stat-icon">
                        <i class="fas fa-exclamation-triangle"></i>
                    </div>
                    <div>
                        <div class="stat-value" id="damagedCopies" runat="server">0</div>
                        <div class="stat-label">Damaged/Lost</div>
                    </div>
                </div>
            </div>
        </div>

        <div class="search-section">
            <div class="search-grid">
                <div class="search-group">
                    <label>
                        <i class="fas fa-search"></i>
                        Search
                    </label>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Barcode, Book Title..."></asp:TextBox>
                </div>
                <div class="search-group">
                    <label>
                        <i class="fas fa-book"></i>
                        Book
                    </label>
                    <asp:DropDownList ID="ddlBook" runat="server">
                        <asp:ListItem Text="All Books" Value=""></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="search-group">
                    <label>
                        <i class="fas fa-heart"></i>
                        Condition
                    </label>
                    <asp:DropDownList ID="ddlCondition" runat="server">
                        <asp:ListItem Text="All Conditions" Value=""></asp:ListItem>
                        <asp:ListItem Text="Excellent" Value="Excellent"></asp:ListItem>
                        <asp:ListItem Text="Good" Value="Good"></asp:ListItem>
                        <asp:ListItem Text="Fair" Value="Fair"></asp:ListItem>
                        <asp:ListItem Text="Poor" Value="Poor"></asp:ListItem>
                        <asp:ListItem Text="Damaged" Value="Damaged"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="search-group">
                    <label>
                        <i class="fas fa-info-circle"></i>
                        Status
                    </label>
                    <asp:DropDownList ID="ddlStatus" runat="server">
                        <asp:ListItem Text="All Statuses" Value=""></asp:ListItem>
                        <asp:ListItem Text="Available" Value="Available"></asp:ListItem>
                        <asp:ListItem Text="Checked Out" Value="Checked Out"></asp:ListItem>
                        <asp:ListItem Text="Under Maintenance" Value="Under Maintenance"></asp:ListItem>
                        <asp:ListItem Text="Damaged" Value="Damaged"></asp:ListItem>
                        <asp:ListItem Text="Lost" Value="Lost"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>
            <div class="btn-group">
                <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary" OnClick="btnSearch_Click" />
                <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" />
            </div>
        </div>

        <div class="view-toggle">
            <button type="button" id="btnGridView" class="toggle-btn active" onclick="showGridView()">
                <i class="fas fa-table"></i> Grid View
            </button>
            <button type="button" id="btnCardView" class="toggle-btn" onclick="showCardView()">
                <i class="fas fa-th-large"></i> Card View
            </button>
        </div>

        <!-- Grid View -->
        <div id="gridView" class="data-table">
            <div class="table-header">
                <div class="table-title">Book Copies List</div>
                <div>
                    <asp:Label ID="lblTotal" runat="server" Text="Total: 0 copies" CssClass="text-secondary"></asp:Label>
                </div>
            </div>
            <div class="table-container">
                <asp:GridView ID="gvBookCopies" runat="server" AutoGenerateColumns="False" CssClass="table" 
                    AllowPaging="True" PageSize="10" OnPageIndexChanging="gvBookCopies_PageIndexChanging"
                    OnRowCommand="gvBookCopies_RowCommand" DataKeyNames="CopyID">
                    <Columns>
                        <asp:BoundField DataField="CopyID" HeaderText="ID" />
                        <asp:BoundField DataField="Barcode" HeaderText="Barcode" />
                        <asp:BoundField DataField="BookTitle" HeaderText="Book Title" />
                        <asp:BoundField DataField="CopyNumber" HeaderText="Copy #" />
                        <asp:BoundField DataField="AcquisitionDate" HeaderText="Acquisition Date" DataFormatString="{0:MMM dd, yyyy}" />
                        <asp:BoundField DataField="AcquisitionPrice" HeaderText="Price" DataFormatString="{0:C}" />
                        <asp:TemplateField HeaderText="Condition">
                            <ItemTemplate>
                                <span class='condition-badge condition-<%# Eval("Condition").ToString().ToLower().Replace(" ", "-") %>'>
                                    <%# Eval("Condition") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='status-badge status-<%# GetStatusClass(Eval("CurrentStatus").ToString()) %>'>
                                    <%# Eval("CurrentStatus") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <div class="action-buttons">
                                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditCopy" CommandArgument='<%# Eval("CopyID") %>' 
                                        CssClass="btn-icon btn-edit" ToolTip="Edit">
                                        <i class="fas fa-edit"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteCopy" CommandArgument='<%# Eval("CopyID") %>' 
                                        CssClass="btn-icon btn-delete" ToolTip="Delete" OnClientClick="return confirm('Are you sure you want to delete this copy?');">
                                        <i class="fas fa-trash"></i>
                                    </asp:LinkButton>
                                </div>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <PagerStyle CssClass="pagination" />
                </asp:GridView>
            </div>
        </div>

        <!-- Card View -->
        <div id="cardView" style="display: none;">
            <asp:Repeater ID="rptBookCopies" runat="server">
                <ItemTemplate>
                    <div class="copy-card">
                        <div class="copy-header">
                            <div class="copy-title">
                                <i class="fas fa-barcode"></i>
                                <%# Eval("Barcode") %>
                            </div>
                            <div class="copy-badges">
                                <span class='condition-badge condition-<%# Eval("Condition").ToString().ToLower().Replace(" ", "-") %>'>
                                    <%# Eval("Condition") %>
                                </span>
                                <span class='status-badge status-<%# GetStatusClass(Eval("CurrentStatus").ToString()) %>'>
                                    <%# Eval("CurrentStatus") %>
                                </span>
                            </div>
                        </div>
                        <div class="copy-details">
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-book"></i>
                                    Book
                                </span>
                                <span class="detail-value"><%# Eval("BookTitle") %></span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-hashtag"></i>
                                    Copy Number
                                </span>
                                <span class="detail-value"><%# Eval("CopyNumber") %></span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-calendar"></i>
                                    Acquisition Date
                                </span>
                                <span class="detail-value"><%# Eval("AcquisitionDate", "{0:MMM dd, yyyy}") %></span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">
                                    <i class="fas fa-dollar-sign"></i>
                                    Price
                                </span>
                                <span class="detail-value"><%# Eval("AcquisitionPrice", "{0:C}") %></span>
                            </div>
                        </div>
                        <div class="copy-actions">
                            <asp:LinkButton ID="btnEditCard" runat="server" CommandName="EditCopy" CommandArgument='<%# Eval("CopyID") %>' 
                                CssClass="btn btn-primary" style="padding: 8px 16px; font-size: 14px;">
                                <i class="fas fa-edit"></i> Edit
                            </asp:LinkButton>
                            <asp:LinkButton ID="btnDeleteCard" runat="server" CommandName="DeleteCopy" CommandArgument='<%# Eval("CopyID") %>' 
                                CssClass="btn btn-danger" style="padding: 8px 16px; font-size: 14px;"
                                OnClientClick="return confirm('Are you sure you want to delete this copy?');">
                                <i class="fas fa-trash"></i> Delete
                            </asp:LinkButton>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- Toast Notification -->
        <div id="toast" class="toast">
            <i id="toastIcon" class="fas fa-check-circle"></i>
            <span id="toastMessage">Operation completed successfully!</span>
        </div>
    </div>

    <script>
        function showToast(message, type) {
            const toast = document.getElementById('toast');
            const toastMessage = document.getElementById('toastMessage');
            const toastIcon = document.getElementById('toastIcon');

            toastMessage.textContent = message;

            // Remove all classes
            toast.classList.remove('success', 'error', 'warning', 'info');

            // Add appropriate class
            toast.classList.add(type);

            // Set appropriate icon
            if (type === 'success') {
                toastIcon.className = 'fas fa-check-circle';
            } else if (type === 'error') {
                toastIcon.className = 'fas fa-exclamation-circle';
            } else if (type === 'warning') {
                toastIcon.className = 'fas fa-exclamation-triangle';
            } else {
                toastIcon.className = 'fas fa-info-circle';
            }

            // Show toast
            toast.classList.add('show');

            // Hide after 3 seconds
            setTimeout(() => {
                toast.classList.remove('show');
            }, 3000);
        }

        function showGridView() {
            document.getElementById('gridView').style.display = 'block';
            document.getElementById('cardView').style.display = 'none';
            document.getElementById('btnGridView').classList.add('active');
            document.getElementById('btnCardView').classList.remove('active');
        }

        function showCardView() {
            document.getElementById('gridView').style.display = 'none';
            document.getElementById('cardView').style.display = 'block';
            document.getElementById('btnGridView').classList.remove('active');
            document.getElementById('btnCardView').classList.add('active');
        }
    </script>
</asp:Content>