"""Load UCI Online Retail II locally. Run from the VS Code terminal."""
from pathlib import Path
from urllib.request import urlopen
from zipfile import ZipFile
from getpass import getpass
import os
import shutil
import sys
import openpyxl
import psycopg

ROOT = Path(__file__).resolve().parent
DATA = ROOT / "data"
URL = "https://archive.ics.uci.edu/static/public/502/online+retail+ii.zip"
HEADERS = ("Invoice", "StockCode", "Description", "Quantity", "InvoiceDate",
           "Price", "Customer ID", "Country")
EXPECTED = 1067371

def workbook():
    DATA.mkdir(exist_ok=True)
    target = DATA / "online_retail_II.xlsx"
    if not target.exists():
        archive = DATA / "online_retail_II.zip"
        if not archive.exists():
            print("Downloading the UCI workbook...")
            with urlopen(URL, timeout=120) as response, archive.with_suffix(".part").open("wb") as out:
                shutil.copyfileobj(response, out)
            archive.with_suffix(".part").replace(archive)
        with ZipFile(archive) as z, z.open(target.name) as src, target.with_suffix(".part").open("wb") as out:
            shutil.copyfileobj(src, out)
        target.with_suffix(".part").replace(target)
    return target

def rows(path):
    book = openpyxl.load_workbook(path, read_only=True, data_only=True)
    try:
        for sheet in book:
            records = sheet.values
            if next(records) != HEADERS:
                raise ValueError(f"Unexpected columns in {sheet.title}. Check your workbook.")
            for n, record in enumerate(records, 2):
                inv, sku, desc, qty, dt, price, customer, country = record
                def as_text(x):
                    return None if x is None else str(x)
                yield (sheet.title, n, as_text(inv), as_text(sku), desc, qty, dt,
                       price, as_text(customer), country)
                if n % 100000 == 0:
                    print(f"{sheet.title}: reached row {n:,}", flush=True)
    finally:
        book.close()

def main():
    config = dict(host="localhost", port=int(os.getenv("PGPORT", "5432")),
                  user=os.getenv("PGUSER", "postgres"), connect_timeout=8,
                  password=getpass("Local PostgreSQL password (typing is hidden): "))
    with psycopg.connect(dbname="postgres", autocommit=True, **config) as admin:
        if not admin.execute("SELECT 1 FROM pg_database WHERE datname='retail_analytics'").fetchone():
            admin.execute("CREATE DATABASE retail_analytics")
    with psycopg.connect(dbname="retail_analytics", **config) as db:
        db.execute((ROOT / "sql/00_schema.sql").read_text())
        count = db.execute("SELECT COUNT(*) FROM raw.transactions").fetchone()[0]
        if count == EXPECTED:
            print("Existing full row count detected. Skipping import.")
            return
        if count:
            raise ValueError("Table already contains data. Inspect it before importing. No rows changed.")
        with db.cursor() as cursor:
            path = workbook()
            with cursor.copy("COPY raw.transactions (source_sheet,source_row,invoice_no,stock_code,description,quantity,invoice_date,unit_price,customer_id,country) FROM STDIN") as stream:
                for item in rows(path):
                    stream.write_row(item)
        total = db.execute("SELECT COUNT(*) FROM raw.transactions").fetchone()[0]
        if total != EXPECTED:
            raise ValueError(f"Unexpected count {total}. Rolling back import.")
    print(f"Committed {total:,} records to retail_analytics. Run sql/01_verify.sql.")

if __name__ == "__main__":
    try:
        main()
    except (psycopg.Error, OSError, ValueError) as error:
        sys.exit(f"Setup stopped: {error}\nSee troubleshooting in README.md.")
