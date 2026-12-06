# Green Grass Library: Data Warehouse and Loan Analytics

A data engineering project that builds a data warehouse for a library loan system. The project involves cleaning raw library data, loading it into a relational (OLTP) database, designing a star schema data warehouse in MySQL, analysing borrowing patterns using SQL, and storing book data in MongoDB.

**Course:** Data Engineering, Diploma in Applied AI & Analytics, Singapore Polytechnic  
**Type:** Group project (3 members) with individual components  
**Tools:** MySQL, MongoDB (mongosh), SQL, Python (pandas)

---

## Project Goal

The library wanted to better understand loan duration and borrowing activity using completed loan transactions (books that were borrowed and returned).

The project aimed to:

- Clean raw library data and load it into an OLTP database.
- Design a data warehouse to support analysis of borrowing trends, book popularity and seasonal patterns.
- Use SQL to answer business questions and generate insights that could help the library plan its resources and activities.

## Project Overview & Key Findings

As a team, we developed a library data warehouse containing **12,343 completed loans** from 2020 to 2025. Six analyses were conducted to explore different aspects of library borrowing activity.

| Analysis | Key Finding |
|---|---|
| Loans by day of week | Sunday recorded the highest number of loans (4,425), followed by Saturday (4,189). Friday was the quietest with 655. |
| Loans handled by staff | Staff workloads were relatively balanced, with each handling between 214 and 281 loans. |
| Genre popularity over time | Completed loans increased from 460 in 2020 to 7,796 in 2025. Research Journal, Science and Children were among the most borrowed genres. |
| Monthly borrowing trends | December recorded the highest number of loans (3,370), while January (470) and February (479) had the lowest. |
| Loan duration by age group | Average loan duration ranged from 8.41 to 9.64 days. Members below 18 had the longest average loan duration. |
| Top 10 members by loans | The top five members had between 324 and 454 loans each and came from all three membership tiers. |

### Business Recommendations

Based on the team's analysis, the library could:

- Allocate more staff and resources during busier periods, especially weekends and December.
- Maintain sufficient copies of popular book genres.
- Review borrowing patterns across age groups and consider sending return reminders.
- Engage active borrowers through personalised book recommendations or loyalty programmes.

## Database Design

### OLTP Database ERD

![OLTP Database ERD](images/oltp-erd.png)

### Data Warehouse Star Schema

A star schema was used to organise the data into a central fact table and four dimension tables, making analytical queries easier to manage.

![Data Warehouse Star Schema](images/dw-erd.png)

### Data Warehouse Physical Schema

![Data Warehouse Physical Schema](images/dw-schema.png)

### Data Warehouse Tables

| Table | Type | Description |
|---|---|---|
| `FactLoan` | Fact | One row per completed loan, with `LoanDuration` and `DaysOverdue` as measures. |
| `DimMember` | Dimension | Member details such as gender, age group, membership tier and borrow limit. |
| `DimBook` | Dimension | Book copy details such as title, author, genre, minimum tier and status. |
| `DimStaff` | Dimension | Staff details including employment type, department and start date. |
| `DimTime` | Dimension | Date information including day, day of week, month, quarter and year. |

### Design Choices

- Only completed loans were included because loan duration requires a return date.
- Surrogate keys were used for the fact and dimension tables.
- The time dimension was designed at day level.
- `AgeGroup` was calculated from date of birth during the ETL process.

## Data Cleaning (OLTP)

The raw datasets contained several data quality issues that needed to be addressed before loading them into the database.

Examples included:

- Invalid foreign keys, such as a `TierID` value (`T00001`) that did not exist.
- Inconsistent gender values such as "Male" and "Female", which needed to be standardised to fit `CHAR(1)`.
- Inconsistent date and datetime formats.
- Misspelled values, such as "Availble" instead of "Available".
- A loan record referencing a book copy and staff member that did not exist, which was removed.
- Extra columns and a placeholder membership tier ("SuperAdmin") that were not part of the membership policy.
- Blank occupations were retained as `NULL`. Staff records with unclear start dates were kept because the correct dates could not be determined.

## Data Warehouse Loading and Validation

- Created the warehouse tables using `DW_create.sql`.
- Loaded data from the OLTP database using `DW_insert.sql`.
- Compared record counts between the OLTP database and the data warehouse. For example, both contained 301 members and 1,265 book copies.
- Checked sample records to validate calculated fields such as `AgeGroup`, `LoanDuration` and `DaysOverdue`.

## MongoDB (Individual Component)

- Built a `Book` collection using data from the OLTP tables.
- Each document contains book details, total copies, lost copies and total loan count.
- Created aggregation queries in mongosh to identify books with high loan counts and compare genres by number of books and average loans.

## Individual Analysis

As part of the group project, I was responsible for two of the business analyses using SQL.

### Analysis 3: Borrowing Trends of Book Genres Over Time

- Analysed borrowing trends for Research Journal, Science and Children from 2020 to 2025.
- Compared changes in borrowing activity across the three genres.
- Identified the increase in completed loan transactions from 460 in 2020 to 7,796 in 2025.
- Recommended maintaining sufficient copies of popular genres to meet borrowing demand.

### Analysis 4: Monthly Borrowing Trends

- Analysed completed loan transactions across different months from 2020 to 2025.
- Identified December as the busiest month, with 3,370 completed loan transactions.
- Observed that borrowing activity generally increased towards the end of the year.
- Recommended planning staffing, resources and promotional activities around seasonal borrowing patterns.

## Individual Report: Common Table Expressions (CTEs)

I explored how Common Table Expressions (CTEs) can simplify complex loan reporting queries.

- Wrote equivalent reports using both subqueries and CTEs.
- Compared the results and confirmed that both approaches produced the same outputs.
- Found that CTEs made the queries easier to read and update because repeated calculations could be written once.
- Also learned that CTEs do not necessarily improve query performance and are not needed for every simple query.
  
The full individual report is available here: [View CTE Report](reports/cte-report.pdf).
## My Contributions to the Group Project

- **Data Cleaning:** Cleaned the Member and Staff datasets using Python and pandas.
- **Data Warehouse Development:** Contributed to writing SQL statements for creating the data warehouse tables and loading data from the OLTP database.
- **SQL Analysis:** Wrote and analysed the genre popularity and monthly borrowing queries (Analysis 3 and 4).

## Individual Components

- **MongoDB:** Built the Book collection using data from the OLTP tables and wrote aggregation queries to analyse book and genre information.
- **CTE Report:** Developed an individual report comparing subqueries and Common Table Expressions (CTEs) for loan reporting.

## What I Learned

- Identifying and resolving data quality issues before loading data into a database.
- Designing an OLTP database and a star schema data warehouse.
- Writing SQL queries for ETL, data validation and business analysis.
- Turning query results into meaningful insights and recommendations.
- Working with MongoDB aggregation pipelines and SQL CTEs.
- Collaborating on a data engineering project while completing individual components.

## Repository Structure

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
│   └── DENG CA2.ipynb
│
├── images/
│   ├── oltp-erd.png
│   ├── dw-erd.png
│   └── dw-schema.png
│
├──reports/
│   └── cte-report.pdf
│ 
└── README.md
```

**Note:** The original datasets are not included in this repository.
