import pandas as pd
from sqlalchemy import create_engine
from dotenv import load_dotenv
import os
from urllib.parse import quote_plus

load_dotenv()

DB_USER = os.getenv("DB_USER", "root")
DB_PASSWORD = quote_plus(os.getenv("DB_PASSWORD", ""))
DB_HOST = os.getenv("DB_HOST", "localhost")
DB_PORT = os.getenv("DB_PORT", "3306")
DB_NAME = os.getenv("DB_NAME", "marketpulse_ai")

engine = create_engine(
    f"mysql+mysqlconnector://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
)

from pathlib import Path

PROJECT_ROOT = Path(__file__).resolve().parent.parent

DATA_PATH = PROJECT_ROOT / "data" / "processed" / "marketpulse_cleaned.csv"

df = pd.read_csv(DATA_PATH)

print("Dataset loaded successfully!")
print("Dataset shape:", df.shape)

# Select only columns that exist in the SQL table
columns = [
    "age", "job", "marital", "education", "default",
    "balance", "housing", "loan", "contact", "day",
    "month", "duration", "campaign", "pdays", "previous",
    "poutcome", "y", "age_group", "balance_segment",
    "previous_campaign_status", "conversion_flag"
]

df = df.rename(columns={"default": "default_status"})
df = df[[
    "age", "job", "marital", "education", "default_status",
    "balance", "housing", "loan", "contact", "day",
    "month", "duration", "campaign", "pdays", "previous",
    "poutcome", "y", "age_group", "balance_segment",
    "previous_campaign_status", "conversion_flag"
]]

df.to_sql(
    name="campaign_data",
    con=engine,
    if_exists="append",
    index=False,
    chunksize=1000
)

print("Data successfully loaded into MySQL!")
print("Rows loaded:", len(df))