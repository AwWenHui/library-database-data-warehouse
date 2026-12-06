USE CA2DW2B2307;

-- Analysis 1
-- What are the number of loans by each day of the week?
-- Business Objective
-- To analyse which day of the week are the busiest.
-- This helps the library identify borrowing patterns based on the days and that staffing and book availability 
-- should be optimized for different days to better meet the needs of the borrowers.

SELECT dt.DayOfWeek, COUNT(fl.LoanKey) AS TotalLoans
FROM FactLoan fl
JOIN DimTime dt ON fl.TimeKey = dt.TimeKey
GROUP BY dt.DayOfWeek
ORDER BY TotalLoans DESC;

-- Analysis 2
-- Which staff members handle the most loans?
-- Business Objective
-- To analyse the distribution of workload among staff members.
-- This helps the library identify which staff are handling the highest number of loans. 
-- Insights from this analysis can help with workload balancing and recognition of high-performing staff. 
-- Additionally, it highlights whether certain staff may be overburdened, 
-- ensuring fair allocation of responsibilities and improving overall efficiency in loan processing.

SELECT ds.Name AS StaffName, COUNT(fl.LoanKey) AS LoansHandled
FROM FactLoan fl
JOIN DimStaff ds ON fl.StaffKey = ds.StaffKey
GROUP BY ds.Name
ORDER BY LoansHandled DESC;

-- Analysis 3
-- How has the popularity of different book genres changed over time?
-- Business Objective
-- To analyse how the borrowing trend of different book genres has changed over time using 
-- completed loan transactions. This helps the library identify borrowing patterns over the years  
-- and support future book purchasing decisions based on borrowing demand.

SELECT dt.Year, db.Genre, COUNT(*) AS TotalLoans
FROM FactLoan fl
INNER JOIN DimTime dt
ON fl.TimeKey = dt.TimeKey
INNER JOIN DimBook db
ON fl.BookKey = db.BookKey
GROUP BY dt.Year, db.Genre
ORDER BY dt.Year, db.Genre;
    
-- Analysis 4
-- Are there seasonal borrowing patterns throughout the year?
-- Business Objective
-- To analyse the borrowing trend across different months using completed loan transactions.
-- This helps the library identify seasonal borrowing patterns and better plan staffing,
-- resources and promotional activities throughout the year.

SELECT dt.Year, dt.Month, dt.MonthName, COUNT(fl.LoanKey) AS TotalLoans
FROM FactLoan fl
INNER JOIN DimTime dt
ON fl.TimeKey = dt.TimeKey
GROUP BY dt.Year, dt.Month, dt.MonthName
ORDER BY dt.Year, dt.Month;

-- Analysis 5
-- What is the average loan duration by member age group?
-- Business Objective
-- To analyse borrowing behaviour across different age groups.
-- This helps the library understand which age groups borrow more frequently
-- and whether they keep books for different lengths of time.

SELECT
    dm.AgeGroup,
    COUNT(*) AS TotalLoans,
    ROUND(AVG(fl.LoanDuration), 2) AS AverageLoanDuration
FROM FactLoan fl
INNER JOIN DimMember dm
    ON fl.MemberKey = dm.MemberKey
WHERE fl.LoanDuration IS NOT NULL
GROUP BY dm.AgeGroup
ORDER BY AverageLoanDuration DESC;

-- Analysis 6
-- Which members have the highest borrowing activity?
-- Business Objective
-- To identify the top 10 members with the highest number of completed loans.
-- This helps the library recognise its most active borrowers and better
-- support member engagement and service planning.

SELECT
    dm.MemberID,
    dm.Name,
    dm.TierName,
    COUNT(*) AS TotalLoans,
    ROUND(AVG(fl.LoanDuration), 2) AS AvgLoanDuration
FROM FactLoan fl
INNER JOIN DimMember dm
    ON fl.MemberKey = dm.MemberKey
WHERE fl.LoanDuration IS NOT NULL
GROUP BY
    dm.MemberID,
    dm.Name,
    dm.TierName
ORDER BY TotalLoans DESC
LIMIT 10;
