# Green Grass Library: Data Warehouse and Loan Analytics

A data engineering project that builds a data warehouse for a library loan system. The project cleans raw library data, loads it into a relational (OLTP) database, designs a star schema data warehouse in MySQL, answers business questions with SQL, and stores book data in MongoDB.

**Course:** Data Engineering, Diploma in Applied AI & Analytics, Singapore Polytechnic  
**Type:** Group project (3 members) with individual parts  
**Tools:** MySQL, MongoDB (mongosh), SQL, Python for data cleaning

---

## Project Goal

The library wanted to study **loan duration and borrowing activity** using completed loans (books that were borrowed and returned). The goal was to:

- Clean the raw data and load it into an OLTP database.
- Design a data warehouse that supports analysis of borrowing trends, book popularity and seasonal patterns.
- Use SQL to find insights that help the library plan staff, books and activities.

## Key Outcome

The data warehouse holds **12,343 completed loans** from 2020 to 2025. Six analyses were done on it:

| Analysis | Key finding |
|---|---|
| Loans by day of week | Weekends are the busiest. Sunday had 4,425 loans and Saturday 4,189. Friday was the quietest with 655. |
| Loans handled by each staff member | Workload is balanced. Staff handled between 214 and 281 loans. |
| Genre popularity over time | Completed loans grew from 460 in 2020 to 7,796 in 2025. Research Journal, Science and Children were the most borrowed genres. |
| Monthly (seasonal) borrowing | Borrowing rises towards the end of the year. December had 3,370 loans, while January (470) and February (479) were the lowest. |
| Loan duration by age group | Average loan duration was similar for all groups (8.41 to 9.64 days). Under 18 kept books the longest (9.64 days). |
| Top 10 members by loans | A small group of members borrow most. The top 5 had 324 to 454 loans each, and they come from all three membership tiers. |

**What the library can do with this:**
- Put more staff and books on weekends, and prepare for the December peak.
- Buy more copies of the most borrowed genres.
- Keep the 14-day loan period, and send return reminders to younger members.
- Reach out to the most active borrowers with recommendations or loyalty programmes.

## Data Warehouse Design

A **star schema** was used, because it needs fewer joins and makes queries simpler.

| Table | Type | What it holds |
|---|---|---|
| `FactLoan` | Fact | One row per completed loan. Measures: `LoanDuration`, `DaysOverdue` |
| `DimMember` | Dimension | Gender, age group, membership tier, borrow limit |
| `DimBook` | Dimension | One row per book copy: title, author, genre, minimum tier, status |
| `DimStaff` | Dimension | Employment type, department, start date |
| `DimTime` | Dimension | Day, day of week, month, quarter, year (day level) |

Design choices:
- Only completed loans are included, because loan duration needs a return date.
- Surrogate keys are used for all tables.
- The time dimension is at day level, so it stays small.
- `AgeGroup` is calculated from date of birth during the ETL step.

## Database Design

### OLTP Database ERD
![OLTP ERD](images/oltp-erd.png)

### Data Warehouse Star Schema
![Data Warehouse ERD](images/dw-erd.png)

### Data Warehouse Physical Schema
![Data Warehouse Schema](images/dw-schema.png)

## Data Cleaning (OLTP)

The raw data had several quality issues. Examples:

- Invalid foreign keys, for example a TierID `T00001` that does not exist.
- Gender stored as "Male"/"Female" when the table needs `CHAR(1)`.
- Inconsistent date formats and datetime values mixed with dates.
- Misspelled values, for example "Availble" instead of "Available".
- A loan record that pointed to a book copy and staff member that do not exist (removed).
- Extra columns and a placeholder tier ("SuperAdmin") that were not part of the policy.
- Blank occupations kept as `NULL`. Staff with unclear start dates were kept as they were, because the correct dates could not be known.

## Data Warehouse Loading and Checks

- Created the tables with `DW_create.sql` and loaded them from the OLTP database with `DW_insert.sql`.
- Compared row counts between OLTP and the warehouse (for example 301 members and 1,265 book copies in both).
- Checked sample rows to confirm that `AgeGroup`, `LoanDuration` and `DaysOverdue` were calculated correctly.

## MongoDB (Individual Part)

- Built a `Book` collection from the OLTP tables. Each document has the book details, total copies, lost copies and total loan count.
- Wrote aggregation queries in mongosh to find books with high loan counts and to compare genres by number of books and average loans.

## Individual Report: Common Table Expressions (CTEs)

I studied how CTEs can simplify complex loan reporting queries. I wrote the same reports with subqueries and with CTEs, and both gave the same results. The CTE versions were easier to read and update, because repeated calculations were written once. I also found that CTEs do not make queries faster, and simple queries do not need them.

## My Contributions

- Cleaned the Staff and Member data in Python (pandas).
- Wrote and analysed the genre popularity and monthly borrowing analyses (Analysis 3 and 4).
- Built the MongoDB collection and queries.
- Wrote the individual CTE report.

## Repository Files

```text
library-database-data-warehouse/
│
├── sql/
│   ├── OLTP_insert.sql
│   ├── DW_create.sql
│   ├── DW_insert.sql
│   └── DW_query.sql
│
├── mongo/
│   └── mongo_queries.js
│
├── cleaning/
│   └── DENG CA2.ipynb #Member and staff cleaning
│
└── README.md
```

The datasets are not included in this repository.

## What I Learned

- Finding and fixing data quality issues before loading data.
- Designing a star schema and choosing the fact and dimension tables.
- Writing ETL queries and checking that loaded data is correct.
- Turning SQL results into business insights.
- Using MongoDB aggregation pipelines and CTEs in SQL.
