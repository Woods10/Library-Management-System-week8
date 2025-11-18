DATABASE: Library Management System
============================================================

1. Create Database
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;
============================================================
2. Tables
============================================================

Table: Members
CREATE TABLE Members (
    member_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(15),
    membership_date DATE NOT NULL
);

Table: Books
CREATE TABLE Books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    publisher VARCHAR(100),
    publication_year YEAR,
    isbn VARCHAR(20) UNIQUE NOT NULL,
    copies_available INT DEFAULT 0
);

Table: Categories
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50) UNIQUE NOT NULL
);

Table: Book_Category (Many-to-Many relationship between Books and Categories)
CREATE TABLE Book_Category (
    book_id INT NOT NULL,
    category_id INT NOT NULL,
    PRIMARY KEY (book_id, category_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES Categories(category_id) ON DELETE CASCADE
);

 Table: Borrowings (Tracks which member borrowed which book)
CREATE TABLE Borrowings (
    borrowing_id INT AUTO_INCREMENT PRIMARY KEY,
    member_id INT NOT NULL,
    book_id INT NOT NULL,
    borrow_date DATE NOT NULL,
    return_date DATE,
    due_date DATE NOT NULL,
    FOREIGN KEY (member_id) REFERENCES Members(member_id) ON DELETE CASCADE,
    FOREIGN KEY (book_id) REFERENCES Books(book_id) ON DELETE CASCADE
);

Table: Staff
CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone_number VARCHAR(15)
);

 3. Sample Data (Optional)

INSERT INTO Members (first_name, last_name, email, phone_number, membership_date)
VALUES ('John', 'Doe', 'john.doe@example.com', '0712345678', '2025-01-01');

INSERT INTO Books (title, author, publisher, publication_year, isbn, copies_available)
VALUES ('Introduction to Databases', 'Jane Smith', 'Tech Press', 2023, '978-1234567890', 5);

INSERT INTO Categories (category_name)
VALUES ('Technology'), ('Science'), ('Fiction');

INSERT INTO Book_Category (book_id, category_id)
VALUES (1, 1);

INSERT INTO Staff (first_name, last_name, position, email, phone_number)
VALUES ('Alice', 'Wangari', 'Librarian', 'alice.wangari@example.com', '0723456789');

INSERT INTO Borrowings (member_id, book_id, borrow_date, due_date)
VALUES (1, 1, '2025-11-01', '2025-11-15');

 Features Included:

1. Well-structured tables**: Members, Books, Categories, Borrowings, Staff.
2. Constraints: PRIMARY KEY, FOREIGN KEY, UNIQUE, NOT NULL.
3. Relationships:

    One-to-Many: Members → Borrowings, Books → Borrowings
    Many-to-Many: Books ↔ Categories (via Book_Category)
4. Sample data: Optional, but useful to test queries.
Do you want me to create the ER diagram?
