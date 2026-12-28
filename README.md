# Retail analytics | First SQL lab
Start by finding which countries generated the most sales and how missing customer IDs change the answer. Use Python for ingestion and write the analysis yourself in PostgreSQL.

## Windows setup
1. Install [Python 3.12 or 3.13](https://www.python.org/downloads/windows/) with the Python launcher and [PostgreSQL for Windows](https://www.postgresql.org/download/windows/) with the server included. Keep the local postgres password private. Default port 5432. Use your own local installation.
2. Open the extracted folder containing start.py via File > Open Folder in VS Code. Install the recommended Microsoft Python and PostgreSQL extensions.
3. In Terminal > New Terminal (PowerShell), run each line separately. No activation needed.

~~~powershell
py -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
.\.venv\Scripts\python.exe start.py
~~~

Enter the local database password when prompted. Nothing appears while you type. The script creates retail_analytics if missing, downloads and reads both sheets, and commits after checking the total. Allow several minutes. It skips a table with the expected count and stops on a different nonzero count. A matching count alone does not prove the data are identical.

4. Open the PostgreSQL sidebar, add a connection with host localhost, port 5432, database retail_analytics, user postgres and your local password. Select that connection when running SQL. Right-click the database and select New Query if you need a connected editor.
5. Run sql/01_verify.sql. Expect 525,461 and 541,910 rows, totaling 1,067,371, with 243,007 missing customer IDs. Check the sheet dates before assuming they represent separate time windows.
6. Work in sql/02_first_assignment.sql. Select each statement to run it individually. Compare with sql/03_check_your_work.sql only after your attempt. Record your findings in findings.md.

## Troubleshooting
- If py is unavailable, try python --version and use python instead of py in the first command. Reopen VS Code after installing Python.
- If requirements.txt is missing, open the folder containing start.py. If a module is missing, use the exact virtual environment executable above.
- Connection refused usually means the local server is stopped or the port differs. Check Windows Services for PostgreSQL. For another port run `$env:PGPORT = "5433"` with your actual port before starting the script. Match it in the extension.
- Authentication failed means the local database credentials need checking. Use the password set during PostgreSQL installation. Never commit passwords.
- If the download fails, obtain the workbook from the source below. Extract it into data/online_retail_II.xlsx and rerun start.py.
- If interrupted, let PostgreSQL roll back and rerun. Do not delete original rows to make totals match.
- If SQL says relation does not exist, run SELECT current_database(); and confirm retail_analytics.

## Data and next steps
Source: Daqing Chen, [Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii), UCI Machine Learning Repository, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Headers standardized and source sheet and row added. Prices in GBP. The workbook is downloaded locally and excluded from Git.

A line is a product entry, not a whole invoice. The key (source_sheet, source_row) identifies the original location. It does not deduplicate business transactions. Missing customers can still contribute revenue. The positive sales exercise excludes cancellations and is only a preliminary estimate. Costs are absent, so do not label sales as profit.

Keep raw unchanged. Next, create a staging view to classify cancellations and suspicious records. Check for repeat lines across sheets before aggregating. Build an invoice-level view and reconcile its sums. Then add monthly revenue growth with LAG and connect Power BI to the validated views.
