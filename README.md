# Retail analytics | First SQL lab
Start by finding which countries generated the most sales and how missing customer IDs change the answer. Use Python for ingestion and write the analysis yourself in PostgreSQL.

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

