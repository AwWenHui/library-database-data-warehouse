USE CA2DW2B2307;

DROP PROCEDURE IF EXISTS fill_date_dimension;
DELIMITER //
CREATE PROCEDURE fill_date_dimension(IN startdate DATE, IN stopdate DATE)
BEGIN
    DECLARE currentdate DATE;
    SET currentdate = startdate;
    WHILE currentdate <= stopdate DO
        INSERT INTO DimTime
		(FullDate,
            Day,
            DayOfWeek,
            Month,
            MonthName,
            Quarter,
            Year)
        VALUES
        ( currentdate,
            DAY(currentdate),
            DAYNAME(currentdate),
            MONTH(currentdate),
            MONTHNAME(currentdate),
            QUARTER(currentdate),
            YEAR(currentdate)
        );
        SET currentdate = ADDDATE(currentdate, INTERVAL 1 DAY);
    END WHILE;
END //
DELIMITER ;
CALL fill_date_dimension('2020-01-01', '2026-02-04');


INSERT INTO DimMember
( MemberID, Name, Gender, Occupation, RegistrationDatetime, AgeGroup, TierName, TierLevel, BorrowLimit )
SELECT m.MemberID, m.Name, m.Gender, m.Occupation, m.RegistrationDatetime,
IF(TIMESTAMPDIFF(YEAR,m.DOB,CURDATE()) < 18,'Under 18', 
IF(TIMESTAMPDIFF(YEAR,m.DOB,CURDATE()) <=30,'18-30',
IF(TIMESTAMPDIFF(YEAR,m.DOB,CURDATE()) <=50,'31-50','51 and above'))),
mt.TierName, mt.TierLevel, mt.BorrowLimit
FROM CA22B2307.Member m
INNER JOIN CA22B2307.MembershipTier mt
ON m.TierID = mt.TierID ;




INSERT INTO DimStaff
( StaffID, Name, Gender, EmploymentType, Department, StartDate)
SELECT
    StaffID, Name, Gender, EmploymentType, Department, StartDate
FROM CA22B2307.Staff;




INSERT INTO DimBook
( BookID, CopySeqNo, Title, Author, Genre, MinimumTier, Status )
SELECT
    b.BookID, bc.CopySeqNo, b.Title, b.Author, b.Genre, mt.TierName, bc.Status
FROM CA22B2307.Book b
INNER JOIN CA22B2307.BookCopy bc
ON b.BookID = bc.BookID
INNER JOIN CA22B2307.MembershipTier mt
ON b.MinTierID = mt.TierID ;



INSERT INTO FactLoan
( MemberKey, BookKey, StaffKey, TimeKey, StartLoanDate, LoanDuration, DaysOverdue)
SELECT
    dm.MemberKey, db.BookKey, ds.StaffKey, dt.TimeKey, DATE(l.StartDatetime), 
    DATEDIFF(l.ReturnDatetime, l.StartDatetime),
    GREATEST(DATEDIFF(l.ReturnDatetime, l.DueDate), 0)
FROM CA22B2307.Loan l

INNER JOIN DimMember dm
ON l.MemberID = dm.MemberID

INNER JOIN DimBook db
ON l.BookID = db.BookID
AND l.CopySeqNo = db.CopySeqNo

INNER JOIN DimStaff ds
ON l.StaffID = ds.StaffID

INNER JOIN DimTime dt
ON DATE(l.StartDatetime) = dt.FullDate

WHERE l.ReturnDatetime IS NOT NULL;

-- Verification
SELECT COUNT(*) FROM CA22B2307.Member;
SELECT COUNT(*) FROM CA2DW2B2307.DimMember;

SELECT COUNT(*) FROM CA22B2307.Staff;
SELECT COUNT(*) FROM CA2DW2B2307.DimStaff;

SELECT COUNT(*) FROM CA22B2307.BookCopy;
SELECT COUNT(*) FROM CA2DW2B2307.DimBook;

SELECT COUNT(*) FROM CA22B2307.Loan
WHERE ReturnDatetime IS NOT NULL;
SELECT COUNT(*) FROM CA2DW2B2307.FactLoan;

SELECT * FROM DimMember LIMIT 5;
SELECT * FROM DimStaff LIMIT 5;
SELECT * FROM DimBook LIMIT 5;
SELECT * FROM FactLoan LIMIT 5;
