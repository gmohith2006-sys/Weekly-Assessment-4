# Weekly-Assessment-4
This repository is a assessment given by my academy for the fourth week.

# 📚 Week 4 SQL Assessment - BookMart Database Challenge

<div align="center">

![SQL](https://img.shields.io/badge/SQL-Advanced-blue?style=for-the-badge&logo=mysql)
![Database](https://img.shields.io/badge/Database-Relational-green?style=for-the-badge)
![Assessment](https://img.shields.io/badge/Assessment-Week%204-orange?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)

**Mastering Advanced SQL Concepts Through Real-World Bookstore Analytics**

[The Unlox Academy](https://unlox.academy/) · DA/DS Track

</div>

---

## 🎯 Overview

This assessment demonstrates advanced SQL proficiency through comprehensive analysis of a **BookMart bookstore database**. The challenge covers 40 questions across three sections, testing mastery of complex SQL concepts including joins, subqueries, window functions, and CTEs.

## 📊 Database Schema

The assessment uses a relational database with three interconnected tables:

### **Authors Table** (10 rows)
- Self-referencing via `mentor_id` for mentorship relationships
- Covers authors from India, USA, UK, Israel, and Canada

### **Books Table** (25 rows)
- Linked to authors via `author_id`
- Spans 7 genres: Fiction, Mythology, Biography, Self-Help, History, Business
- Includes pricing, ratings, and publication data

### **Sales Table** (40 rows)
- Transactional data across 5 Indian cities
- 6 months of sales data (Jan-Jun 2024)
- Customer types: Retail, Corporate, Student

```
┌─────────────┐       ┌─────────────┐       ┌─────────────┐
│   authors   │       │    books    │       │    sales    │
├─────────────┤       ├─────────────┤       ├─────────────┤
│ author_id   │◄──────│ author_id   │       │ book_id     │
│ name        │       │ book_id     │◄──────│ quantity    │
│ country     │       │ title       │       │ sale_date   │
│ born_year   │       │ genre       │       │ city        │
│ mentor_id   │       │ price       │       │ customer_   │
└─────────────┘       │ published_  │       │ type        │
                      │ year        │       └─────────────┘
                      │ avg_rating  │
                      └─────────────┘
```

## 📝 Assessment Structure

### **Section A: Multiple Choice (8 Questions)**
- ✅ JOIN types and behavior
- ✅ NATURAL JOIN pitfalls
- ✅ UNION vs UNION ALL
- ✅ NOT IN NULL trap
- ✅ Correlated subqueries
- ✅ Window function execution order
- ✅ Common Table Expressions (CTEs)

### **Section B: Output Prediction (8 Questions)**
- ✅ Row count predictions
- ✅ Self-join relationship analysis
- ✅ UNION deduplication behavior
- ✅ Aggregate function results
- ✅ Anti-join patterns
- ✅ Window function ranking

### **Section C: Applied SQL (24 Queries)**

#### **C1-C4: Basic Joins**
- INNER JOIN for book-author relationships
- LEFT JOIN for preserving all authors
- Aggregate functions with GROUP BY
- Revenue calculation per genre and city

#### **C5-C7: Extended Joins**
- RIGHT JOIN scenarios
- FULL OUTER JOIN simulation (UNION trick)
- SELF JOIN for mentorship hierarchies

#### **C8-C10: Set Operations**
- CROSS JOIN for combinatorial analysis
- UNION for combining datasets
- Anti-join patterns (LEFT JOIN + IS NULL)

#### **C11-C14: Subqueries**
- Scalar subqueries for filtering
- IN clause with subqueries
- ANY/ALL operators
- Correlated subqueries for row-level comparisons

#### **C15-C17: EXISTS / NOT EXISTS**
- EXISTS for existence checks
- NOT EXISTS for exclusion patterns
- Complex filtering with subqueries

#### **C18-C21: Window Functions**
- PARTITION BY for group-level analytics
- ROW_NUMBER for ranking
- LAG for time-series analysis
- Running totals with SUM() OVER()

#### **C22-C24: CTEs & Synthesis**
- Single CTE for query modularization
- Multi-CTE with ranking
- Comprehensive analytics combining CTEs, window functions, and joins

## 🚀 Key Learnings

- **Advanced JOIN Patterns**: Mastered INNER, LEFT, RIGHT, FULL OUTER, and SELF JOINs
- **Set Operations**: Understanding UNION, UNION ALL, and CROSS JOIN behavior
- **Subquery Mastery**: Scalar, correlated, IN, ANY/ALL subqueries
- **Window Functions**: PARTITION BY, ROW_NUMBER, LAG, running aggregates
- **CTE Architecture**: Building modular, readable complex queries
- **Performance Considerations**: When to use UNION ALL vs UNION, EXISTS vs IN

## 🛠️ Setup Instructions

1. **Install MySQL Workbench** if not already installed
2. **Run the setup script**:
   ```bash
   # Open MySQL Workbench
   # File > Open SQL Script > bookmart_setup.sql
   # Press Ctrl+Shift+Enter
   ```
3. **Verify the setup**:
   ```sql
   USE bookmart;
   SELECT COUNT(*) FROM authors;   -- Should return 10
   SELECT COUNT(*) FROM books;     -- Should return 25
   SELECT COUNT(*) FROM sales;     -- Should return 40
   ```
4. **Run the solutions**:
   ```bash
   # Open Week4_Assessment_Solutions.sql in MySQL Workbench
   # Execute queries individually or in sections
   ```

## 📁 Files Included

- `bookmart_setup.sql` - Database schema and sample data
- `Week4_Assessment_G_Mohit.sql` - Individual submission file
- `README.md` - This documentation file

## 🎓 Assessment Rules

- ✅ Individual work only
- ✅ Proper SQL formatting (uppercase keywords, aligned clauses)
- ✅ Comments explaining complex logic
- ❌ No AI assistance for final submission
- ❌ No copy-paste from classmates
- ❌ No tutorial site answers

## 📈 Complexity Metrics

| Metric | Value |
|--------|-------|
| Total Questions | 40 |
| SQL Queries Written | 24 |
| Tables Analyzed | 3 |
| Total Rows | 75 |
| SQL Concepts Covered | 15+ |
| Estimated Time | 3-4 hours |

## 🏆 Achievement Highlights

- ✅ Mastered anti-join patterns for finding non-matching records
- ✅ Implemented complex window functions for ranking and analytics
- ✅ Built multi-CTE queries for modular, maintainable code
- ✅ Solved the NOT IN NULL trap with EXISTS alternatives
- ✅ Created comprehensive genre-level analytics with top-selling books

## 🔍 Sample Query Highlight

**Finding top-selling book per genre with author and revenue:**

```sql
WITH book_quantity AS (
    SELECT 
        b.book_id,
        b.title,
        b.author_id,
        b.genre,
        SUM(s.quantity) AS total_quantity
    FROM sales s
    JOIN books b ON s.book_id = b.book_id
    GROUP BY b.book_id, b.title, b.author_id, b.genre
),
ranked_books AS (
    SELECT 
        book_id,
        title,
        author_id,
        genre,
        total_quantity,
        ROW_NUMBER() OVER (PARTITION BY genre ORDER BY total_quantity DESC) AS rank_in_genre
    FROM book_quantity
),
genre_revenue AS (
    SELECT 
        b.genre,
        SUM(s.quantity * b.price) AS total_revenue
    FROM sales s
    JOIN books b ON s.book_id = b.book_id
    GROUP BY b.genre
)
SELECT 
    rb.genre,
    rb.title AS top_selling_book,
    a.name AS author_name,
    rb.total_quantity AS book_total_sold,
    gr.total_revenue AS genre_total_revenue
FROM ranked_books rb
JOIN authors a ON rb.author_id = a.author_id
JOIN genre_revenue gr ON rb.genre = gr.genre
WHERE rb.rank_in_genre = 1
ORDER BY gr.total_revenue DESC;
```

## 🤝 Contributing

This is an individual assessment project. For collaboration opportunities or SQL discussions, feel free to connect!

---

<div align="center">

**Built using SQL**

**[The Unlox Academy](https://unlox.academy/)** · Data Analytics/Data Science Track

</div>

