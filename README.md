Coal Price Trends and Statistical Insights Dashboard
📊 Project Overview

The Coal Price Trends Dashboard analyzes and visualizes fluctuations in coal prices across various global benchmarks. It integrates SQL-based statistical insights and Power BI visual analytics to explore key market indicators like mean, median, mode, variance, and correlations between coal and energy commodities.

⚙️ Components
1. SQL Analysis (da_sql.sql)

Performs statistical computations including:

Mean, Median, Mode

Variance and Standard Deviation

Range, Skewness, and Kurtosis

Analyzes 19 numerical columns related to coal, oil, gas, and currency indices from the cleaned_dataset table.

2. Power BI Dashboard (Abhi bi.pbix)

Interactive visualization of coal price trends and global energy market movements.

Includes charts for:

Price comparison by coal grade

Statistical summaries

Correlation insights across energy types

Exchange rate and natural gas impacts

Users can filter by date, region, or commodity type.

3. Python Notebook (Apna.py.ipynb)

Handles data preprocessing, cleaning, and transformation.

Prepares data for SQL analysis and Power BI integration.

🧩 Technologies Used

SQL (MySQL / PostgreSQL)

Power BI

Python (Pandas, NumPy)

🚀 How to Use

Run SQL queries from da_sql.sql on your cleaned_dataset table to extract descriptive statistics.

Use the results to feed the Power BI dashboard (Abhi bi.pbix) for visualization.

Optional: Open the Python notebook to replicate or modify data preprocessing steps.
