CREATE DATABASE LibraryManagement;
USE LibraryManagement;
CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(50),
    PublicationYear year,
    Genre VARCHAR(50));

CREATE TABLE Members (
    MemberID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    MembershipDate DATE);
    
CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY,
    AuthorName VARCHAR(100),
    BirthYear year);  
    
CREATE TABLE Loans (
    LoanID INT PRIMARY KEY,
    BookID INT,
    MemberID INT,
    LoanDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID));
    
CREATE TABLE BookAuthors (
    BookID INT,
    AuthorID INT,
    PRIMARY KEY (BookID, AuthorID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID),
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID));
    
CREATE TABLE Fines (
    FineID INT PRIMARY KEY,
    LoanID INT,
    FineAmount DECIMAL(10,2),
    PaidDate DATE,
    FOREIGN KEY (LoanID) REFERENCES Loans(LoanID));
    
INSERT INTO Books VALUES
(101, 'Harry Potter and the Philosopher Stone', 'J.K. Rowling', 1997, 'Fantasy'),
(102, 'The Hobbit', 'J.R.R. Tolkien', 1937, 'Fantasy'),
(103, 'To Kill a Mockingbird', 'Harper Lee', 1960, 'Fiction'),
(104, '1984', 'George Orwell', 1949, 'Dystopian'),
(105, 'The Great Gatsby', 'F. Scott Fitzgerald', 1925, 'Classic'),
(106, 'Rich Dad Poor Dad', 'Robert Kiyosaki', 1997, 'Finance'),
(107, 'Atomic Habits', 'James Clear', 2018, 'Self Help'),
(108, 'The Alchemist', 'Paulo Coelho', 1988, 'Adventure'),
(109, 'Think and Grow Rich', 'Napoleon Hill', 1937, 'Motivation'),
(110, 'The Psychology of Money', 'Morgan Housel', 2020, 'Finance');
INSERT INTO Books
VALUES
(111,'SQL Basics','John Doe',2023,'Education');

INSERT INTO Members VALUES
(1,'John','Smith','john@gmail.com','2022-01-15'),
(2,'Emma','Johnson','emma@gmail.com','2022-03-10'),
(3,'Michael','Brown','michael@gmail.com','2022-05-18'),
(4,'Sophia','Davis','sophia@gmail.com','2023-01-12'),
(5,'William','Wilson','william@gmail.com','2023-02-25'),
(6,'Olivia','Taylor','olivia@gmail.com','2023-04-05'),
(7,'James','Anderson','james@gmail.com','2023-07-20'),
(8,'Ava','Thomas','ava@gmail.com','2024-01-10');

INSERT INTO Authors VALUES
(1,'J.K. Rowling',1965),
(2,'J.R.R. Tolkien',1892),
(3,'Harper Lee',1926),
(4,'George Orwell',1903),
(5,'F. Scott Fitzgerald',1896),
(6,'Robert Kiyosaki',1947),
(7,'James Clear',1986),
(8,'Paulo Coelho',1947),
(9,'Napoleon Hill',1883),
(10,'Morgan Housel',1984);

INSERT INTO BookAuthors VALUES
(101,1),
(102,2),
(103,3),
(104,4),
(105,5),
(106,6),
(107,7),
(108,8),
(109,9),
(110,10);

INSERT INTO Loans VALUES
(1001,101,1,'2024-01-05','2024-01-20'),
(1002,102,2,'2024-01-10','2024-01-25'),
(1003,103,3,'2024-02-01','2024-02-14'),
(1004,104,4,'2024-02-10','2024-02-25'),
(1005,105,5,'2024-03-01','2024-03-18'),
(1006,106,1,'2024-03-15','2024-03-30'),
(1007,107,2,'2024-04-01','2024-04-16'),
(1008,108,3,'2024-04-10','2024-04-25'),
(1009,109,4,'2024-05-01','2024-05-18'),
(1010,110,5,'2024-05-15','2024-05-30'),
(1011,101,6,'2024-06-01','2024-06-15'),
(1012,102,7,'2024-06-10','2024-06-25'),
(1013,103,8,'2024-07-01','2024-07-15'),
(1014,104,1,'2024-07-20','2024-08-02'),
(1015,105,2,'2024-08-05','2024-08-20');
INSERT INTO Loans VALUES
(1016,106,3,'2024-09-01',NULL),
(1017,107,4,'2024-09-05',NULL);

INSERT INTO Fines VALUES
(1,1001,50.00,'2024-01-22'),
(2,1004,75.00,'2024-02-28'),
(3,1005,100.00,'2024-03-20'),
(4,1008,60.00,'2024-04-28'),
(5,1010,120.00,'2024-06-01'),
(6,1014,90.00,'2024-08-05');