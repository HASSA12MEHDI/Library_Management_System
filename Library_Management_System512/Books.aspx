<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Books.aspx.cs" Inherits="Library_Management_System512.Books" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <style>
     .book-card {
         background: var(--surface);
         border-radius: 12px;
         box-shadow: var(--shadow);
         padding: 20px;
         margin-bottom: 20px;
         transition: all 0.3s ease;
         position: relative;
         overflow: hidden;
     }
     
     .book-card:hover {
         box-shadow: var(--shadow-lg);
         transform: translateY(-2px);
     }
     
     .book-card::before {
         content: '';
         position: absolute;
         top: 0;
         left: 0;
         width: 5px;
         height: 100%;
         background: var(--primary);
     }
     
     .book-header {
         display: flex;
         justify-content: space-between;
         align-items: flex-start;
         margin-bottom: 15px;
     }
     
     .book-title {
         font-size: 20px;
         font-weight: 700;
         color: var(--text-primary);
         margin-bottom: 5px;
         line-height: 1.3;
     }
     
     .book-isbn {
         font-size: 14px;
         color: var(--text-secondary);
         font-family: monospace;
     }
     
     .book-details {
         display: flex;
         flex-wrap: wrap;
         gap: 15px;
         margin-bottom: 15px;
     }
     
     .book-detail {
         display: flex;
         align-items: center;
         gap: 5px;
         font-size: 14px;
         color: var(--text-secondary);
     }
     
     .book-detail i {
         color: var(--primary);
         width: 16px;
     }
     
     .book-description {
         color: var(--text-secondary);
         font-size: 14px;
         line-height: 1.5;
         margin-bottom: 15px;
         display: -webkit-box;
         -webkit-line-clamp: 3;
         -webkit-box-orient: vertical;
         overflow: hidden;
     }
     
     .book-footer {
         display: flex;
         justify-content: space-between;
         align-items: center;
         padding-top: 15px;
         border-top: 1px solid var(--border);
     }
     
     .book-status {
         display: inline-block;
         padding: 4px 10px;
         border-radius: 20px;
         font-size: 12px;
         font-weight: 600;
         text-transform: uppercase;
     }
     
     .status-available { background-color: #d1fae5; color: #065f46; }
     .status-checkedout { background-color: #dbeafe; color: #1e40af; }
     .status-damaged { background-color: #fee2e2; color: #b91c1c; }
     .status-lost { background-color: #f3e8ff; color: #6b21a8; }
     .status-maintenance { background-color: #fef3c7; color: #92400e; }
     
     .book-actions {
         display: flex;
         gap: 10px;
     }
     
     .btn-small {
         padding: 6px 12px;
         font-size: 12px;
         border-radius: 6px;
         border: none;
         cursor: pointer;
         transition: all 0.2s ease;
         display: flex;
         align-items: center;
         gap: 5px;
         text-decoration: none;
     }
     
     .btn-view {
         background-color: var(--primary);
         color: white;
     }
     
     .btn-view:hover {
         background-color: var(--primary-dark);
         color: white;
         text-decoration: none;
     }
     
     .btn-edit {
         background-color: #f3f4f6;
         color: #374151;
     }
     
     .btn-edit:hover {
         background-color: #e5e7eb;
         color: #374151;
         text-decoration: none;
     }
     
     .btn-delete {
         background-color: #fee2e2;
         color: #b91c1c;
     }
     
     .btn-delete:hover {
         background-color: #fecaca;
         color: #b91c1c;
         text-decoration: none;
     }
     
     .filter-section {
         background: var(--surface);
         border-radius: 12px;
         box-shadow: var(--shadow);
         padding: 20px;
         margin-bottom: 24px;
     }
     
     .filter-row {
         display: flex;
         gap: 20px;
         margin-bottom: 15px;
         flex-wrap: wrap;
     }
     
     .filter-group {
         flex: 1;
         min-width: 200px;
     }
     
     .filter-group label {
         display: block;
         margin-bottom: 6px;
         font-weight: 500;
         font-size: 14px;
         color: var(--text-primary);
     }
     
     .filter-control {
         width: 100%;
         padding: 10px;
         border: 1px solid var(--border);
         border-radius: 6px;
         font-size: 14px;
     }
     
     .form-section {
         background: var(--surface);
         border-radius: 12px;
         box-shadow: var(--shadow);
         padding: 20px;
         margin-bottom: 24px;
     }
     
     .form-row {
         display: flex;
         gap: 20px;
         margin-bottom: 15px;
         flex-wrap: wrap;
     }
     
     .form-group {
         flex: 1;
         min-width: 200px;
     }
     
     .form-group label {
         display: block;
         margin-bottom: 6px;
         font-weight: 500;
         font-size: 14px;
         color: var(--text-primary);
     }
     
     .form-control {
         width: 100%;
         padding: 10px;
         border: 1px solid var(--border);
         border-radius: 6px;
         font-size: 14px;
     }
     
     .btn-primary {
         background-color: var(--primary);
         color: white;
         border: none;
         padding: 10px 20px;
         border-radius: 6px;
         font-weight: 500;
         cursor: pointer;
         transition: all 0.2s ease;
         display: flex;
         align-items: center;
         gap: 8px;
     }
     
     .btn-primary:hover {
         background-color: var(--primary-dark);
     }
     
     .btn-secondary {
         background-color: #f3f4f6;
         color: #374151;
         border: none;
         padding: 10px 20px;
         border-radius: 6px;
         font-weight: 500;
         cursor: pointer;
         transition: all 0.2s ease;
         display: flex;
         align-items: center;
         gap: 8px;
     }
     
     .btn-secondary:hover {
         background-color: #e5e7eb;
     }
     
     .tabs {
         display: flex;
         margin-bottom: 20px;
         border-bottom: 1px solid var(--border);
     }
     
     .tab {
         padding: 10px 20px;
         cursor: pointer;
         border-bottom: 2px solid transparent;
         font-weight: 500;
         color: var(--text-secondary);
         transition: all 0.2s ease;
     }
     
     .tab.active {
         color: var(--primary);
         border-bottom-color: var(--primary);
     }
     
     .tab-content {
         display: none;
     }
     
     .tab-content.active {
         display: block;
     }
     
     .empty-state {
         text-align: center;
         padding: 40px;
         color: var(--text-secondary);
     }
     
     .empty-state i {
         font-size: 48px;
         margin-bottom: 16px;
         color: var(--border);
     }
     
     .empty-state h3 {
         margin-bottom: 8px;
         color: var(--text-primary);
     }
     
     .book-copies {
         display: flex;
         gap: 10px;
         margin-top: 10px;
     }
     
     .copy-badge {
         background-color: #f3f4f6;
         color: #374151;
         padding: 4px 8px;
         border-radius: 4px;
         font-size: 12px;
         font-weight: 600;
     }
     
     .copy-badge.available {
         background-color: #d1fae5;
         color: #065f46;
     }
     
     .copy-badge.checkedout {
         background-color: #dbeafe;
         color: #1e40af;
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
         padding: 20px;
         border-radius: 12px;
         width: 80%;
         max-width: 800px;
         max-height: 80vh;
         overflow-y: auto;
     }
     
     .close {
         color: var(--text-secondary);
         float: right;
         font-size: 28px;
         font-weight: bold;
         cursor: pointer;
     }
     
     .close:hover {
         color: var(--text-primary);
     }
     
     .book-details-grid {
         display: grid;
         grid-template-columns: 1fr 1fr;
         gap: 20px;
         margin-bottom: 20px;
     }
     
     .book-detail-item {
         margin-bottom: 10px;
     }
     
     .book-detail-label {
         font-weight: 600;
         color: var(--text-primary);
         margin-bottom: 5px;
     }
     
     .book-detail-value {
         color: var(--text-secondary);
     }
     
     .book-authors {
         margin-top: 20px;
     }
     
     .author-tag {
         display: inline-block;
         background-color: #f3f4f6;
         color: #374151;
         padding: 4px 10px;
         border-radius: 20px;
         font-size: 12px;
         margin-right: 8px;
         margin-bottom: 8px;
     }
     
     .author-tag.primary {
         background-color: var(--primary);
         color: white;
     }
     
     .stats-card {
         background: var(--surface);
         border-radius: 12px;
         box-shadow: var(--shadow);
         padding: 20px;
         margin-bottom: 20px;
         text-align: center;
     }
     
     .stats-number {
         font-size: 32px;
         font-weight: 700;
         color: var(--primary);
         margin-bottom: 5px;
     }
     
     .stats-label {
         font-size: 14px;
         color: var(--text-secondary);
     }
     
     .search-box {
         position: relative;
         margin-bottom: 20px;
     }
     
     .search-box input {
         width: 100%;
         padding: 10px 40px 10px 15px;
         border: 1px solid var(--border);
         border-radius: 6px;
         font-size: 14px;
     }
     
     .search-box i {
         position: absolute;
         right: 15px;
         top: 50%;
         transform: translateY(-50%);
         color: var(--text-secondary);
     }
     
     .hidden {
         display: none;
     }
     
     .alert {
         padding: 15px;
         margin-bottom: 20px;
         border-radius: 6px;
         display: none;
     }
     
     .alert-success {
         background-color: #d1fae5;
         color: #065f46;
         border: 1px solid #a7f3d0;
     }
     
     .alert-danger {
         background-color: #fee2e2;
         color: #b91c1c;
         border: 1px solid #fecaca;
     }
     
     .author-selection {
         display: flex;
         gap: 20px;
     }
     
     .author-list {
         flex: 2;
     }
     
     .primary-author {
         flex: 1;
     }
 </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="pageTitle" runat="server">
     Books Management
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="mainContent" runat="server">
      <asp:HiddenField ID="hfEditMode" runat="server" Value="false" />
  <asp:HiddenField ID="hfBookId" runat="server" Value="0" />
  
  <div class="tabs">
      <div class="tab active" data-tab="list">Books List</div>
      <div class="tab" data-tab="add">Add New Book</div>
      <div class="tab" data-tab="stats">Statistics</div>
  </div>
  
  <!-- Books List Tab -->
  <div id="list-tab" class="tab-content active">
      <div class="search-box">
          <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by title, ISBN, author..."></asp:TextBox>
          <i class="fas fa-search"></i>
      </div>
      
      <div class="filter-section">
          <h3 style="margin-bottom: 15px;">Filter Books</h3>
          <div class="filter-row">
              <div class="filter-group">
                  <label for="ddlCategoryFilter">Category</label>
                  <asp:DropDownList ID="ddlCategoryFilter" runat="server" CssClass="filter-control">
                      <asp:ListItem Value="0">All Categories</asp:ListItem>
                  </asp:DropDownList>
              </div>
              <div class="filter-group">
                  <label for="ddlPublisherFilter">Publisher</label>
                  <asp:DropDownList ID="ddlPublisherFilter" runat="server" CssClass="filter-control">
                      <asp:ListItem Value="0">All Publishers</asp:ListItem>
                  </asp:DropDownList>
              </div>
              <div class="filter-group">
                  <label for="ddlStatusFilter">Status</label>
                  <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="filter-control">
                      <asp:ListItem Value="">All Statuses</asp:ListItem>
                      <asp:ListItem Value="Available">Available</asp:ListItem>
                      <asp:ListItem Value="Checked Out">Checked Out</asp:ListItem>
                      <asp:ListItem Value="Damaged">Damaged</asp:ListItem>
                      <asp:ListItem Value="Lost">Lost</asp:ListItem>
                      <asp:ListItem Value="Under Maintenance">Under Maintenance</asp:ListItem>
                  </asp:DropDownList>
              </div>
          </div>
          <div class="filter-row">
              <div class="filter-group">
                  <label for="ddlLanguageFilter">Language</label>
                  <asp:DropDownList ID="ddlLanguageFilter" runat="server" CssClass="filter-control">
                      <asp:ListItem Value="">All Languages</asp:ListItem>
                      <asp:ListItem Value="English">English</asp:ListItem>
                      <asp:ListItem Value="Spanish">Spanish</asp:ListItem>
                      <asp:ListItem Value="French">French</asp:ListItem>
                      <asp:ListItem Value="German">German</asp:ListItem>
                      <asp:ListItem Value="Chinese">Chinese</asp:ListItem>
                      <asp:ListItem Value="Japanese">Japanese</asp:ListItem>
                      <asp:ListItem Value="Other">Other</asp:ListItem>
                  </asp:DropDownList>
              </div>
              <div class="filter-group">
                  <label for="txtYearFrom">Publication Year (From)</label>
                  <asp:TextBox ID="txtYearFrom" runat="server" CssClass="filter-control" TextMode="Number"></asp:TextBox>
              </div>
              <div class="filter-group">
                  <label for="txtYearTo">Publication Year (To)</label>
                  <asp:TextBox ID="txtYearTo" runat="server" CssClass="filter-control" TextMode="Number"></asp:TextBox>
              </div>
              <div class="filter-group" style="display: flex; align-items: flex-end;">
                  <asp:Button ID="btnFilter" runat="server" CausesValidation="false" Text="Apply Filters" CssClass="btn-primary" OnClick="btnFilter_Click" />
              </div>
              <div class="filter-group" style="display: flex; align-items: flex-end;">
                  <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn-secondary" OnClick="btnReset_Click" />
              </div>
          </div>
      </div>
      
      <div class="books-section">
          <asp:Panel ID="pnlAlert" runat="server" CssClass="alert" Visible="false">
              <asp:Label ID="lblMessage" runat="server"></asp:Label>
          </asp:Panel>
          
          <asp:Repeater ID="rptBooks" runat="server" OnItemCommand="rptBooks_ItemCommand">
              <ItemTemplate>
                  <div class="book-card">
                      <div class="book-header">
                          <div>
                              <div class="book-title">
                                  <asp:LinkButton ID="btnViewBook" runat="server" CommandName="View" CommandArgument='<%# Eval("BookID") %>' CssClass="btn-link">
                                      <%# Eval("Title") %>
                                  </asp:LinkButton>
                              </div>
                              <div class="book-isbn">ISBN: <%# Eval("ISBN") %></div>
                          </div>
                          <div class="book-status status-<%# Eval("Status").ToString().ToLower().Replace(" ", "") %>">
                              <%# Eval("Status") %>
                          </div>
                      </div>
                      
                      <div class="book-details">
                          <div class="book-detail">
                              <i class="fas fa-book"></i>
                              <span>Edition: <%# Eval("Edition") %></span>
                          </div>
                          <div class="book-detail">
                              <i class="fas fa-calendar"></i>
                              <span><%# Eval("PublicationYear") %></span>
                          </div>
                          <div class="book-detail">
                              <i class="fas fa-globe"></i>
                              <span><%# Eval("Language") %></span>
                          </div>
                          <div class="book-detail">
                              <i class="fas fa-file-alt"></i>
                              <span><%# Eval("NumberOfPages") %> pages</span>
                          </div>
                      </div>
                      
                      <div class="book-description">
                          <%# Eval("Description") %>
                      </div>
                      
                      <div class="book-copies">
                          <div class="copy-badge <%# Convert.ToInt32(Eval("AvailableCopies")) > 0 ? "available" : "" %>">
                              <%# Eval("AvailableCopies") %> Available
                          </div>
                          <div class="copy-badge <%# Convert.ToInt32(Eval("TotalCopies")) - Convert.ToInt32(Eval("AvailableCopies")) > 0 ? "checkedout" : "" %>">
                              <%# Convert.ToInt32(Eval("TotalCopies")) - Convert.ToInt32(Eval("AvailableCopies")) %> Checked Out
                          </div>
                      </div>
                      
                      <div class="book-footer">
                          <div>
                              <div class="book-detail">
                                  <i class="fas fa-building"></i>
                                  <span><%# GetPublisherName(Eval("PublisherID")) %></span>
                              </div>
                              <div class="book-detail">
                                  <i class="fas fa-tag"></i>
                                  <span><%# GetCategoryName(Eval("CategoryID")) %></span>
                              </div>
                          </div>
                          <div class="book-actions">
                              <asp:LinkButton ID="btnView" runat="server" CommandName="View" CausesValidation="false" CommandArgument='<%# Eval("BookID") %>' CssClass="btn-small btn-view">
                                  <i class="fas fa-eye"></i> View
                              </asp:LinkButton>
                              <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CausesValidation="false" CommandArgument='<%# Eval("BookID") %>' CssClass="btn-small btn-edit">
                                  <i class="fas fa-edit"></i> Edit
                              </asp:LinkButton>
                              <asp:LinkButton ID="btnDelete" runat="server" CausesValidation="false" CommandName="Delete" CommandArgument='<%# Eval("BookID") %>' CssClass="btn-small btn-delete" OnClientClick="return confirm('Are you sure you want to delete this book?');">
                                  <i class="fas fa-trash"></i> Delete
                              </asp:LinkButton>
                          </div>
                      </div>
                  </div>
              </ItemTemplate>
          </asp:Repeater>
          
          <asp:Panel ID="pnlEmpty" runat="server" CssClass="empty-state" Visible="false">
              <i class="fas fa-book"></i>
              <h3>No books found</h3>
              <p>Try adjusting your filters or add a new book to library.</p>
          </asp:Panel>
      </div>
  </div>
  
  <!-- Add New Book Tab -->
  <div id="add-tab" class="tab-content">
      <div class="form-section">
          <h3 style="margin-bottom: 15px;">Book Information</h3>
          <div class="form-row">
              <div class="form-group">
                  <label for="txtISBN">ISBN</label>
                  <asp:TextBox ID="txtISBN" runat="server" CssClass="form-control" MaxLength="20"></asp:TextBox>
                  <asp:RequiredFieldValidator ID="rfvISBN" runat="server" ControlToValidate="txtISBN" 
                      ErrorMessage="ISBN is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
              </div>
              <div class="form-group">
                  <label for="txtTitle">Title</label>
                  <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" MaxLength="255"></asp:TextBox>
                  <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" 
                      ErrorMessage="Title is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
              </div>
          </div>
          <div class="form-row">
              <div class="form-group">
                  <label for="txtEdition">Edition</label>
                  <asp:TextBox ID="txtEdition" runat="server" CssClass="form-control" MaxLength="20"></asp:TextBox>
                  <asp:RequiredFieldValidator ID="rfvEdition" runat="server" ControlToValidate="txtEdition" 
                      ErrorMessage="Edition is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
              </div>
              <div class="form-group">
                  <label for="txtPublicationYear">Publication Year</label>
                  <asp:TextBox ID="txtPublicationYear" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                  <asp:RequiredFieldValidator ID="rfvPublicationYear" runat="server" ControlToValidate="txtPublicationYear" 
                      ErrorMessage="Publication year is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                  <asp:RangeValidator ID="rvPublicationYear" runat="server" ControlToValidate="txtPublicationYear" 
                      MinimumValue="1000" MaximumValue="9999" Type="Integer" 
                      ErrorMessage="Please enter a valid year" ForeColor="Red" Display="Dynamic"></asp:RangeValidator>
              </div>
          </div>
          <div class="form-row">
              <div class="form-group">
                  <label for="ddlLanguage">Language</label>
                  <asp:DropDownList ID="ddlLanguage" runat="server" CssClass="form-control">
                      <asp:ListItem Value="English">English</asp:ListItem>
                      <asp:ListItem Value="Spanish">Spanish</asp:ListItem>
                      <asp:ListItem Value="French">French</asp:ListItem>
                      <asp:ListItem Value="German">German</asp:ListItem>
                      <asp:ListItem Value="Chinese">Chinese</asp:ListItem>
                      <asp:ListItem Value="Japanese">Japanese</asp:ListItem>
                      <asp:ListItem Value="Other">Other</asp:ListItem>
                  </asp:DropDownList>
              </div>
              <div class="form-group">
                  <label for="txtNumberOfPages">Number of Pages</label>
                  <asp:TextBox ID="txtNumberOfPages" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                  <asp:RequiredFieldValidator ID="rfvNumberOfPages" runat="server" ControlToValidate="txtNumberOfPages" 
                      ErrorMessage="Number of pages is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                  <asp:RangeValidator ID="rvNumberOfPages" runat="server" ControlToValidate="txtNumberOfPages" 
                      MinimumValue="1" MaximumValue="99999" Type="Integer" 
                      ErrorMessage="Please enter a valid number of pages" ForeColor="Red" Display="Dynamic"></asp:RangeValidator>
              </div>
          </div>
          <div class="form-row">
              <div class="form-group">
                  <label for="txtPrice">Price</label>
                  <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number" step="0.01"></asp:TextBox>
                  <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtPrice" 
                      ErrorMessage="Price is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                  <asp:RangeValidator ID="rvPrice" runat="server" ControlToValidate="txtPrice" 
                      MinimumValue="0" MaximumValue="99999.99" Type="Double" 
                      ErrorMessage="Please enter a valid price" ForeColor="Red" Display="Dynamic"></asp:RangeValidator>
              </div>
              <div class="form-group">
                  <label for="ddlPublisher">Publisher</label>
                  <asp:DropDownList ID="ddlPublisher" runat="server" CssClass="form-control">
                  </asp:DropDownList>
                  <asp:RequiredFieldValidator ID="rfvPublisher" runat="server" ControlToValidate="ddlPublisher" 
                      InitialValue="0" ErrorMessage="Publisher is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
              </div>
          </div>
          <div class="form-row">
              <div class="form-group">
                  <label for="ddlCategory">Category</label>
                  <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control">
                  </asp:DropDownList>
                  <asp:RequiredFieldValidator ID="rfvCategory" runat="server" ControlToValidate="ddlCategory" 
                      InitialValue="0" ErrorMessage="Category is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
              </div>
              <div class="form-group">
                  <label for="txtShelfLocation">Shelf Location</label>
                  <asp:TextBox ID="txtShelfLocation" runat="server" CssClass="form-control" MaxLength="50"></asp:TextBox>
                  <asp:RequiredFieldValidator ID="rfvShelfLocation" runat="server" ControlToValidate="txtShelfLocation" 
                      ErrorMessage="Shelf location is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
              </div>
          </div>
          <div class="form-row">
              <div class="form-group">
                  <label for="txtTotalCopies">Total Copies</label>
                  <asp:TextBox ID="txtTotalCopies" runat="server" CssClass="form-control" TextMode="Number">1</asp:TextBox>
                  <asp:RequiredFieldValidator ID="rfvTotalCopies" runat="server" ControlToValidate="txtTotalCopies" 
                      ErrorMessage="Total copies is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                  <asp:RangeValidator ID="rvTotalCopies" runat="server" ControlToValidate="txtTotalCopies" 
                      MinimumValue="1" MaximumValue="999" Type="Integer" 
                      ErrorMessage="Please enter a valid number of copies" ForeColor="Red" Display="Dynamic"></asp:RangeValidator>
              </div>
              <div class="form-group">
                  <label for="chkIsReferenceOnly">Reference Only</label>
                  <asp:CheckBox ID="chkIsReferenceOnly" runat="server" />
              </div>
          </div>
          <div class="form-row">
              <div class="form-group" style="flex: 2;">
                  <label for="txtDescription">Description</label>
                  <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5"></asp:TextBox>
                  <asp:RequiredFieldValidator ID="rfvDescription" runat="server" ControlToValidate="txtDescription" 
                      ErrorMessage="Description is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
              </div>
          </div>
          
          <h3 style="margin: 20px 0 15px;">Authors</h3>
          <div class="author-selection">
              <div class="author-list">
                  <div class="form-group">
                      <label for="ddlAuthors">Select Authors (Hold Ctrl/Cmd to select multiple)</label>
                      <asp:ListBox ID="ddlAuthors" runat="server" CssClass="form-control" SelectionMode="Multiple" Rows="8"></asp:ListBox>
                  </div>
              </div>
              <div class="primary-author">
                  <div class="form-group">
                      <label for="ddlPrimaryAuthor">Primary Author</label>
                      <asp:DropDownList ID="ddlPrimaryAuthor" runat="server" CssClass="form-control">
                          <asp:ListItem Value="0">Select Primary Author</asp:ListItem>
                      </asp:DropDownList>
                  </div>
              </div>
          </div>
          
          <div class="form-row">
              <asp:Button ID="btnSave" runat="server" Text="Save Book" CssClass="btn-primary" OnClick="btnSave_Click" />
              <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn-secondary" CausesValidation="false" OnClick="btnCancel_Click" />
          </div>
      </div>
  </div>
  
  <!-- Statistics Tab -->
  <div id="stats-tab" class="tab-content">
      <div class="filter-row">
          <div class="stats-card">
              <div class="stats-number">
                  <asp:Label ID="lblTotalBooks" runat="server">0</asp:Label>
              </div>
              <div class="stats-label">Total Books</div>
          </div>
          <div class="stats-card">
              <div class="stats-number">
                  <asp:Label ID="lblAvailableBooks" runat="server">0</asp:Label>
              </div>
              <div class="stats-label">Available Books</div>
          </div>
          <div class="stats-card">
              <div class="stats-number">
                  <asp:Label ID="lblCheckedOutBooks" runat="server">0</asp:Label>
              </div>
              <div class="stats-label">Checked Out Books</div>
          </div>
          <div class="stats-card">
              <div class="stats-number">
                  <asp:Label ID="lblTotalCopies" runat="server">0</asp:Label>
              </div>
              <div class="stats-label">Total Copies</div>
          </div>
      </div>
      
      <div class="form-section">
          <h3 style="margin-bottom: 15px;">Books by Category</h3>
          <asp:Repeater ID="rptCategoryStats" runat="server">
              <ItemTemplate>
                  <div class="book-card">
                      <div class="book-header">
                          <div class="book-title"><%# Eval("CategoryName") %></div>
                          <div class="book-status status-available"><%# Eval("BookCount") %> Books</div>
                      </div>
                      <div class="book-details">
                          <div class="book-detail">
                              <i class="fas fa-book"></i>
                              <span><%# Eval("TotalCopies") %> Total Copies</span>
                          </div>
                          <div class="book-detail">
                              <i class="fas fa-check-circle"></i>
                              <span><%# Eval("AvailableCopies") %> Available Copies</span>
                          </div>
                      </div>
                  </div>
              </ItemTemplate>
          </asp:Repeater>
      </div>
  </div>
  
  <!-- Book Details Modal -->
  <div id="bookModal" class="modal">
      <div class="modal-content">
          <span class="close">&times;</span>
          <h3 id="modalTitle">Book Details</h3>
          <div id="modalBody">
              <!-- Content will be populated dynamically -->
          </div>
      </div>
  </div>
  
  <!-- Hidden button for search postback -->
  <asp:Button ID="btnSearch" runat="server" CssClass="hidden" OnClick="btnFilter_Click" />
  
  <script>
      // Tab switching functionality
      document.addEventListener('DOMContentLoaded', function() {
          const tabs = document.querySelectorAll('.tab');
          const tabContents = document.querySelectorAll('.tab-content');
          
          tabs.forEach(tab => {
              tab.addEventListener('click', function() {
                  const tabId = this.getAttribute('data-tab');
                  
                  // Remove active class from all tabs and contents
                  tabs.forEach(t => t.classList.remove('active'));
                  tabContents.forEach(tc => tc.classList.remove('active'));
                  
                  // Add active class to clicked tab and corresponding content
                  this.classList.add('active');
                  document.getElementById(tabId + '-tab').classList.add('active');
              });
          });
          
          // Modal functionality
          const modal = document.getElementById('bookModal');
          const closeBtn = document.querySelector('.close');
          
          closeBtn.addEventListener('click', function() {
              modal.style.display = 'none';
          });
          
          window.addEventListener('click', function(event) {
              if (event.target === modal) {
                  modal.style.display = 'none';
              }
          });
          
          // Search functionality - fixed version
          const searchBox = document.getElementById('<%= txtSearch.ClientID %>');
          if (searchBox) {
              searchBox.addEventListener('keyup', function (event) {
                  if (event.key === 'Enter') {
                      __doPostBack('<%= btnSearch.UniqueID %>', '');
                  }
              });
          }
          
          // Check if we're in edit mode and switch to add tab
          const editMode = document.getElementById('<%= hfEditMode.ClientID %>');
          if (editMode && editMode.value === 'true') {
              document.querySelector('.tab[data-tab="add"]').click();
              document.querySelector('.form-section h3').textContent = 'Edit Book';
              document.getElementById('<%= btnSave.ClientID %>').textContent = 'Update Book';
          }
      });

      // Function to open modal with book details
      function openBookModal(title, content) {
          document.getElementById('modalTitle').textContent = title;
          document.getElementById('modalBody').innerHTML = content;
          document.getElementById('bookModal').style.display = 'block';
      }
  </script>
</asp:Content>
