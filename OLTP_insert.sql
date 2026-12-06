INSERT INTO MembershipTier 
(TierID, TierName, TierLevel, BorrowLimit) 
VALUES
('T0001','Basic',1,20),
('T0002','Advanced',2,30),
('T0003','Premium',3,50);

select count(*) From loan;
select count(*) From book;
select count(*)From bookcopy;
select count(*) From member;
select count(*) From membershiptier;
select count(*) From staff;

#import wizard cldnt handle NULL ReturnDatetime so manually insert
INSERT INTO Loan (MemberID, StaffID, BookID, CopySeqNo, StartDatetime, DueDate, ReturnDatetime)
VALUES ('M0017', 'S0045', 'B00489', 2, '2025-12-31 15:31:44', '2026-01-14', NULL);


