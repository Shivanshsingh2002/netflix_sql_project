# Netflix Data Analysis Using SQL

## 📌 Project Overview

This project focuses on analyzing Netflix Movies and TV Shows data using **PostgreSQL** to uncover meaningful insights about Netflix's content library.

The objective is to explore content distribution, ratings, countries, genres, actors, directors, release trends, and other key patterns using SQL queries.

This project demonstrates practical SQL skills by solving 15 real-world business questions using data analysis techniques.

## 🎯 Project Objectives

- Analyze the distribution of Movies and TV Shows.
- Identify the most common content ratings.
- Explore content production across different countries.
- Identify the longest movies and TV shows with multiple seasons.
- Analyze content addition trends over the years.
- Explore popular genres, directors, and actors.
- Categorize content based on keywords in descriptions.

## 🛠️ Tools & Technologies

- **Database:** PostgreSQL
- **Language:** SQL
- **Dataset:** Netflix Movies and TV Shows
- **Platform:** pgAdmin / PostgreSQL

## 📂 Dataset Information

The dataset contains information about Netflix Movies and TV Shows.

| Attribute | Description |
|---|---|
| show_id | Unique content identifier |
| type | Movie or TV Show |
| title | Title of the content |
| director | Director's name |
| casts | Cast members |
| country | Country of production |
| date_added | Date added to Netflix |
| release_year | Original release year |
| rating | Content rating |
| duration | Movie duration or TV show seasons |
| listed_in | Genre or category |
| description | Content description |

**Dataset size:** 8,807 records and 12 columns.

## 🔍 Business Questions & SQL Analysis

The project solves the following 15 analytical questions:

1. Count the number of Movies vs TV Shows.
2. Find the most common rating for Movies and TV Shows.
3. List all Movies released in a specific year (2020).
4. Find the top 5 countries with the most content on Netflix.
5. Identify the longest movie.
6. Find content added to Netflix in the last 5 years.
7. Find all Movies and TV Shows directed by Rajiv Chilaka.
8. List all TV Shows with more than 5 seasons.
9. Count the number of content items in each genre.
10. Analyze yearly Netflix content additions in India.
11. List all Movies that belong to the Documentary genre.
12. Find all content without a director.
13. Find Movies featuring Salman Khan released in the last 10 years.
14. Find the top 10 actors appearing in the highest number of Indian-produced content items.
15. Categorize content based on the presence of keywords such as 'kill' and 'violence' in descriptions.

## 💡 SQL Concepts Practiced

This project covers the following SQL concepts:

- SELECT, WHERE, GROUP BY, ORDER BY
- Aggregate Functions (COUNT)
- Window Functions (RANK)
- Common Table Expressions (CTE)
- CASE Statements
- String Functions (SPLIT_PART, STRING_TO_ARRAY)
- Array Unnesting (UNNEST)
- Type Casting
- Date Functions (TO_DATE, EXTRACT)
- Pattern Matching (ILIKE)
- Subqueries
- LIMIT

## 📊 Key Learning Outcomes

Through this project, I gained practical experience in:

- Writing SQL queries to solve analytical problems.
- Working with structured datasets.
- Performing data aggregation and filtering.
- Analyzing categorical and time-based data.
- Using window functions to rank results.
- Handling multi-value columns such as countries, genres, and cast members.
- Applying SQL techniques to real-world business scenarios.

## 📁 Project Structure

```text
Netflix-Data-Analysis/
│
├── Netflix_data.csv
├── Solutions.sql
└── README.md
```

## 🚀 How to Run This Project

1. Download or clone this repository.
2. Open PostgreSQL using pgAdmin or your preferred SQL editor.
3. Create a database for the Netflix project.
4. Import `Netflix_data.csv` into a table named `netflix`.
5. Open `Solutions.sql` in your SQL editor.
6. Execute the queries to explore the Netflix dataset.

## 👨‍💻 Author

**Shivansh Singh**

Data Analyst | SQL | Python | Power BI

GitHub: [Shivanshsingh2002](https://github.com/Shivanshsingh2002)

---

⭐ If you find this project useful, feel free to explore the SQL queries and share your feedback.
