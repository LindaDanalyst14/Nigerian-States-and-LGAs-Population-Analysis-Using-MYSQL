# Nigerian-States-and-LGAs-Population-Analysis-Using-MYSQL
This project focuses on cleaning, transforming, normalizing and analyzing Nigeria's State and Local Government Area (LGA) population dataset using Mysql. The original dataset contained each state’s LGAs and population in separate columns, making it difficult to perform nationwide analysis. To overcome this, I transformed the data into a normalized structure using SQL and carried out several analytical queries

I normalized the dataset using UNION ALL into three columns:
STATE | LGA | POPULATION| 
This transformation made nationwide analysis significantly easier.

# SQL Analysis Performed
1️⃣ Displayed all LGAs by population
2️⃣ Found the most populous LGA
3️⃣ Retrieved the Top 10 Most Populous LGAs
4️⃣ Calculated Total Population of Nigeria
5️⃣ Calculated Population for Each State
6️⃣ Retrieved States with Population Greater Than a Threshold
7️⃣ Detected Duplicate Population Values
8️⃣ Identified Duplicate LGA Records
9️⃣ Ranked States by Total Population
🔟 Created a Reusable SQL View


# SQL Concepts Demonstrated
This project demonstrates practical use of:
* SELECT
* UNION ALL
* CAST()
* REPLACE()
* SUM()
* COUNT()
* GROUP BY
* HAVING
* ORDER BY
* LIMIT
* CREATE VIEW
* Aggregate Functions
* Data Cleaning
* Data Transformation
* Data Normalization

# 📈 Key Insights
Through this project I was able to:
* Transform a denormalized dataset into a structured format suitable for analysis.
* Clean numeric data stored as text.
* Analyze population distribution across Nigeria.
* Rank LGAs by population.
* Calculate total population by state.
* Detect duplicate records and duplicate population values.
* Create reusable SQL views for future analysis.

# 🚀 Challenges Faced
Throughout the project I encountered and resolved several SQL issues, including:
* Syntax errors (Error 1064)
* Unknown column errors (Error 1054)
* Incorrect use of aliases
* Ordering numeric values stored as text
* Renaming imported tables
* Handling commas in numeric columns
* Debugging UNION ALL statements
* Creating reusable SQL views
Resolving these challenges strengthened my understanding of SQL syntax, debugging techniques, and data transformation.

# 📚 What I Learned
This project significantly improved my understanding of:
* Writing complex SQL queries
* Debugging SQL syntax
* Normalizing wide datasets
* Performing real-world population analysis
* Using SQL Views for reusable queries
* Working with aggregate functions
* Structuring SQL projects for portfolio presentation


# 📌 Future Improvements
* Import the normalized dataset into Power BI for interactive dashboards.
* Create population trend visualizations.
* Build stored procedures for reusable analysis.
* Add indexes to improve query performance.
* Compare state populations using advanced SQL window functions.

# LINKS
https://github.com/LindaDanalyst14/Nigerian-States-and-LGAs-Population-Analysis-Using-MYSQL/blob/main/population%20sql%20query.sql


# ⭐ Conclusion
This project provided hands-on experience in transforming a complex, real-world dataset into a structured format suitable for analysis. By applying SQL techniques such as data cleaning, normalization, aggregation, and view creation, I was able to generate meaningful insights into Nigeria’s LGA and state populations while strengthening my SQL problem-solving and debugging skills.

