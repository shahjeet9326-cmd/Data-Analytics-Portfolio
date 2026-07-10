

SELECT * FROM Books;
SELECT * FROM Members;
SELECT * FROM Authors;
SELECT * FROM BookAuthors;
SELECT * FROM Loans;
SELECT * FROM Fines;

select * from loans where 
year(loandate)=2024 and
returndate is NULL;

select * from books where
title like 'The Hobbit';

SELECT Title,
CASE WHEN l.BookID IS NOT NULL THEN 'Checked Out'
	ELSE 'Available'
    END AS Availability
	FROM Books b
	LEFT JOIN Loans l
	ON b.BookID = l.BookID
	AND l.ReturnDate IS NULL;
    
SELECT * FROM Members
WHERE MemberID in (
    SELECT MemberID
    FROM Loans
    GROUP BY MemberID
    HAVING COUNT(*) > 2);

select MemberID,
count(*)'books borrowed'
From loans
Group By memberId;

select loanid,
sum(fineamount)'total fine'
from fines
group by loanid
having sum(fineamount)>10;

SELECT
b.BookID, b.Title,
COUNT(l.LoanID) AS TimesBorrowed
FROM Books b
JOIN Loans l
ON (b.BookID = l.BookID)
GROUP BY b.BookID, b.Title
ORDER BY TimesBorrowed DESC
LIMIT 5;

select title, loandate, returndate
from books 
join loans
using (bookid);

select * from books
left outer join loans
on (books.bookid = loans.bookid);

select authorid,
count(bookid)'total books writen'
from books
inner join bookauthors
using (bookid)
group by authorid;

SELECT b.BookID, b.Title
FROM Books b
INNER JOIN BookAuthors ba
ON b.BookID = ba.BookID
WHERE ba.AuthorID IN (
SELECT AuthorID
FROM Authors
WHERE BirthYear > 1960);

SELECT b.Title, a.AuthorName, f.FineAmount
FROM Books b
INNER JOIN BookAuthors ba
ON b.BookID = ba.BookID
INNER JOIN Authors a
ON ba.AuthorID = a.AuthorID
INNER JOIN Loans l
ON b.BookID = l.BookID
LEFT JOIN Fines f
ON l.LoanID = f.LoanID
WHERE f.FineAmount IS NOT NULL;
