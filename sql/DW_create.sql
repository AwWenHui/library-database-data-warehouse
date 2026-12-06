DROP DATABASE IF EXISTS ca2dw2B2307;
CREATE DATABASE ca2dw2B2307;
USE ca2dw2B2307;

-- Dimension Tables

-- Time Dimension
CREATE TABLE DimTime (
    TimeKey INT AUTO_INCREMENT PRIMARY KEY, 
    FullDate DATE NOT NULL,
    Day INT NOT NULL,
    DayOfWeek VARCHAR(20) NOT NULL,
    Month INT NOT NULL,
    MonthName VARCHAR(20) NOT NULL,
    Quarter INT NOT NULL,
    Year INT NOT NULL
);

-- Member Dimension
CREATE TABLE DimMember (
    MemberKey INT AUTO_INCREMENT PRIMARY KEY,
    MemberID CHAR(10) NOT NULL,
    Name VARCHAR(100) NOT NULL,
    Gender VARCHAR(10) NOT NULL,
    Occupation VARCHAR(50),
    RegistrationDatetime DATETIME NOT NULL,
    AgeGroup VARCHAR(20), -- Derived from DOB during ETL
    TierName VARCHAR(20) NOT NULL,
    TierLevel INT NOT NULL,
    BorrowLimit INT NOT NULL
);

-- Staff Dimension
CREATE TABLE DimStaff (
    StaffKey INT AUTO_INCREMENT PRIMARY KEY,
    StaffID CHAR(10) NOT NULL,
    Name VARCHAR(100) NOT NULL,
    Gender VARCHAR(10) NOT NULL,
    EmploymentType VARCHAR(20) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    StartDate DATE NOT NULL
);

-- Book Dimension
CREATE TABLE DimBook (
    BookKey INT AUTO_INCREMENT PRIMARY KEY,
    BookID CHAR(10) NOT NULL,
    CopySeqNo INT NOT NULL,
    Title VARCHAR(200) NOT NULL,
    Author VARCHAR(100) NOT NULL,
    Genre VARCHAR(50) NOT NULL,
    MinimumTier VARCHAR(20) NOT NULL,
    Status VARCHAR(20) NOT NULL
);

-- Fact Table
CREATE TABLE FactLoan (
    LoanKey INT AUTO_INCREMENT PRIMARY KEY,
    MemberKey INT NOT NULL,
    BookKey INT NOT NULL,
    StaffKey INT NOT NULL,
    TimeKey INT NOT NULL,
    StartLoanDate DATE NOT NULL,
    LoanDuration INT,  -- DATEDIFF(ReturnDate, StartLoanDate)
    DaysOverdue INT,   -- GREATEST(DATEDIFF(ReturnDate, DueDate), 0)

    FOREIGN KEY (MemberKey) REFERENCES DimMember(MemberKey),
    FOREIGN KEY (BookKey) REFERENCES DimBook(BookKey),
    FOREIGN KEY (StaffKey) REFERENCES DimStaff(StaffKey),
    FOREIGN KEY (TimeKey) REFERENCES DimTime(TimeKey)
);

