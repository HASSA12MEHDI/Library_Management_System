<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Settings.aspx.cs" Inherits="Library_Management_System512.Settings" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .settings-container {
            background: var(--surface);
            border-radius: 12px;
            box-shadow: var(--shadow);
            padding: 24px;
            margin-bottom: 24px;
        }
        
        .settings-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            padding-bottom: 16px;
            border-bottom: 1px solid var(--border);
        }
        
        .settings-title {
            font-size: 20px;
            font-weight: 600;
            color: var(--text-primary);
        }
        
        .btn-add {
            background: var(--primary);
            color: white;
            border: none;
            padding: 10px 16px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 6px;
        }
        
        .btn-add:hover {
            background: var(--primary-dark);
            transform: translateY(-1px);
        }
        
        .settings-grid {
            width: 100%;
            border-collapse: collapse;
        }
        
        .settings-grid th {
            background: rgba(37, 99, 235, 0.05);
            padding: 12px 16px;
            text-align: left;
            font-weight: 600;
            font-size: 14px;
            color: var(--text-primary);
            border-bottom: 1px solid var(--border);
        }
        
        .settings-grid td {
            padding: 12px 16px;
            font-size: 14px;
            border-bottom: 1px solid var(--border);
        }
        
        .settings-grid tr:hover {
            background: rgba(37, 99, 235, 0.02);
        }
        
        .action-buttons {
            display: flex;
            gap: 8px;
        }
        
        .btn-edit, .btn-delete {
            padding: 6px 10px;
            border-radius: 6px;
            border: none;
            font-size: 12px;
            cursor: pointer;
            transition: all 0.2s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }
        
        .btn-edit {
            background: var(--warning);
            color: white;
        }
        
        .btn-edit:hover {
            background: #d97706;
        }
        
        .btn-delete {
            background: var(--error);
            color: white;
        }
        
        .btn-delete:hover {
            background: #dc2626;
        }
        
        .modal {
            display: none;
            position: fixed;
            z-index: 1000;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0,0,0,0.5);
        }
        
        .modal-content {
            background-color: var(--surface);
            margin: 5% auto;
            padding: 24px;
            border-radius: 12px;
            width: 500px;
            max-width: 90%;
            box-shadow: var(--shadow-lg);
        }
        
        .modal-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        
        .modal-title {
            font-size: 18px;
            font-weight: 600;
        }
        
        .close {
            color: var(--text-secondary);
            font-size: 24px;
            font-weight: bold;
            cursor: pointer;
        }
        
        .close:hover {
            color: var(--text-primary);
        }
        
        .form-group {
            margin-bottom: 16px;
        }
        
        .form-label {
            display: block;
            margin-bottom: 6px;
            font-weight: 500;
            font-size: 14px;
        }
        
        .form-control {
            width: 100%;
            padding: 10px 12px;
            border: 1px solid var(--border);
            border-radius: 6px;
            font-size: 14px;
            transition: border-color 0.2s ease;
        }
        
        .form-control:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }
        
        .form-actions {
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            margin-top: 24px;
        }
        
        .btn-save {
            background: var(--primary);
            color: white;
            border: none;
            padding: 10px 16px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        
        .btn-save:hover {
            background: var(--primary-dark);
        }
        
        .btn-cancel {
            background: var(--secondary);
            color: white;
            border: none;
            padding: 10px 16px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s ease;
        }
        
        .btn-cancel:hover {
            background: #475569;
        }
        
        .notification {
            padding: 12px 16px;
            border-radius: 6px;
            margin-bottom: 16px;
            display: none;
        }
        
        .notification.success {
            background: rgba(16, 185, 129, 0.1);
            color: var(--success);
            border: 1px solid rgba(16, 185, 129, 0.2);
        }
        
        .notification.error {
            background: rgba(239, 68, 68, 0.1);
            color: var(--error);
            border: 1px solid rgba(239, 68, 68, 0.2);
        }
        
        .search-box {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 16px;
        }
        
        .search-input {
            flex: 1;
            padding: 10px 12px;
            border: 1px solid var(--border);
            border-radius: 6px;
            font-size: 14px;
        }
        
        .search-button {
            background: var(--primary);
            color: white;
            border: none;
            padding: 10px 16px;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
        }
        
        .search-button:hover {
            background: var(--primary-dark);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
    System Settings
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
    <div class="settings-container">
        <div class="settings-header">
            <h3 class="settings-title">System Configuration</h3>
            <asp:LinkButton ID="btnAddNew" runat="server" CssClass="btn-add" OnClick="btnAddNew_Click">
                <i class="fas fa-plus"></i> Add New Setting
            </asp:LinkButton>
        </div>
        
        <div id="notificationDiv" class="notification" runat="server"></div>
        
        <div class="search-box">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" placeholder="Search by key or description..."></asp:TextBox>
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="search-button" OnClick="btnSearch_Click" />
            <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="search-button" OnClick="btnReset_Click" />
        </div>
        
        <asp:GridView ID="gvSettings" runat="server" AutoGenerateColumns="False" CssClass="settings-grid" 
            AllowPaging="True" PageSize="10" OnPageIndexChanging="gvSettings_PageIndexChanging"
            OnRowCommand="gvSettings_RowCommand" OnRowDataBound="gvSettings_RowDataBound">
            <Columns>
                <asp:BoundField DataField="SettingID" HeaderText="ID" ReadOnly="True" SortExpression="SettingID" />
                <asp:BoundField DataField="SettingKey" HeaderText="Key" SortExpression="SettingKey" />
                <asp:BoundField DataField="SettingValue" HeaderText="Value" SortExpression="SettingValue" />
                <asp:BoundField DataField="Description" HeaderText="Description" SortExpression="Description" />
                <asp:BoundField DataField="SettingType" HeaderText="Type" SortExpression="SettingType" />
                <asp:BoundField DataField="UpdatedBy" HeaderText="Updated By" SortExpression="UpdatedBy" />
                <asp:BoundField DataField="UpdatedDate" HeaderText="Updated Date" SortExpression="UpdatedDate" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <div class="action-buttons">
                            <asp:LinkButton ID="lnkEdit" runat="server" CommandName="EditSetting" CommandArgument='<%# Eval("SettingID") %>' CssClass="btn-edit">
                                <i class="fas fa-edit"></i> Edit
                            </asp:LinkButton>
                            <asp:LinkButton ID="lnkDelete" runat="server" CommandName="DeleteSetting" CommandArgument='<%# Eval("SettingID") %>' CssClass="btn-delete"
                                OnClientClick="return confirm('Are you sure you want to delete this setting?');">
                                <i class="fas fa-trash"></i> Delete
                            </asp:LinkButton>
                        </div>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <PagerStyle CssClass="pagination" HorizontalAlign="Center" />
        </asp:GridView>
    </div>
    
    <!-- Modal for Add/Edit -->
    <div id="settingModal" class="modal" runat="server">
        <div class="modal-content">
            <div class="modal-header">
                <h4 class="modal-title" id="modalTitle" runat="server">Add New Setting</h4>
                <asp:LinkButton ID="closeModal" runat="server" CssClass="close" OnClick="btnCancel_Click">&times;</asp:LinkButton>
            </div>
            
            <div class="form-group">
                <label for="txtSettingKey" class="form-label">Setting Key</label>
                <asp:TextBox ID="txtSettingKey" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            
            <div class="form-group">
                <label for="txtSettingValue" class="form-label">Setting Value</label>
                <asp:TextBox ID="txtSettingValue" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
            </div>
            
            <div class="form-group">
                <label for="txtDescription" class="form-label">Description</label>
                <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control"></asp:TextBox>
            </div>
            
            <div class="form-group">
                <label for="ddlSettingType" class="form-label">Setting Type</label>
                <asp:DropDownList ID="ddlSettingType" runat="server" CssClass="form-control">
                    <asp:ListItem Text="General" Value="General"></asp:ListItem>
                    <asp:ListItem Text="Security" Value="Security"></asp:ListItem>
                    <asp:ListItem Text="Notification" Value="Notification"></asp:ListItem>
                    <asp:ListItem Text="Display" Value="Display"></asp:ListItem>
                    <asp:ListItem Text="System" Value="System"></asp:ListItem>
                </asp:DropDownList>
            </div>
            
            <div class="form-actions">
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn-cancel" OnClick="btnCancel_Click" />
                <asp:Button ID="btnSave" runat="server" Text="Save Setting" CssClass="btn-save" OnClick="btnSave_Click" />
            </div>
            
            <asp:HiddenField ID="hfSettingID" runat="server" />
        </div>
    </div>
</asp:Content>