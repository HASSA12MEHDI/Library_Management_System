# Library Management System

A comprehensive web-based Library Management System built with ASP.NET Web Forms and SQL Server, designed to streamline library operations including book cataloging, member management, loan tracking, and returns processing.

## 🚀 Features

### 📚 Book Management
- **Book Cataloging**: Add, edit, and manage book information with ISBN, titles, and authors
- **Inventory Tracking**: Track multiple copies of each book with unique barcodes
- **Availability Status**: Real-time tracking of book availability and current status

### 👥 Member Management
- **Member Registration**: Register and manage library members with unique member codes
- **Membership Types**: Support for different membership levels with varying loan limits
- **Member Status**: Track active/inactive members and their current loan counts

### 🔄 Loan & Return System
- **Book Loans**: Process new book loans with due date tracking
- **Returns Processing**: Handle book returns with automatic fine calculation
- **Renewal System**: Allow book renewals with configurable limits
- **Fine Management**: Automatic late fee calculation and tracking

### 📊 Reporting & Analytics
- **Active Loans Dashboard**: View all current loans with status indicators
- **Loan History**: Comprehensive historical data of all transactions
- **Statistics**: Real-time statistics on loans, overdue items, and fines
- **Search & Filter**: Advanced search capabilities across all data

### 🛡️ Security & Audit
- **Audit Logging**: Track all system changes and transactions
- **User Management**: Role-based access control (if implemented)
- **Data Validation**: Comprehensive input validation and error handling

## 🛠️ Technology Stack

### Backend
- **Framework**: ASP.NET Web Forms (C#)
- **Database**: Microsoft SQL Server
- **ORM**: ADO.NET with stored procedures

### Frontend
- **UI**: HTML5, CSS3, JavaScript
- **Styling**: Custom CSS with responsive design
- **Icons**: Font Awesome for iconography
- **Components**: ASP.NET Web Controls

### Architecture
- **Pattern**: Multi-layer architecture with separation of concerns
- **Data Access**: Repository pattern with SQL connection management
- **Business Logic**: Dedicated business layer for loan rules and validations

## 📋 Prerequisites

Before running this application, ensure you have:

- **.NET Framework** 4.7.2 or later
- **SQL Server** 2012 or later (Express edition supported)
- **IIS Express** or full IIS for hosting
- **Visual Studio** 2019 or later (recommended)

## 🚀 Installation & Setup

### 1. Database Setup
```sql
-- Create the database and execute the provided SQL scripts
-- The application expects a database named 'LibraryDB'
-- Run the table creation scripts in the correct order:
-- 1. Members, Books, Authors, BookAuthors
-- 2. BookCopies, Loans, Fines
-- 3. AuditLog (if available)
