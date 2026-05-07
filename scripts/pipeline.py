import pandas as pd
from sqlalchemy import create_engine

# EXTRACT
df = pd.read_csv("data/healthcare.csv")

df.columns = df.columns.str.strip().str.lower().str.replace(" ", "_")

print(df.columns)  # debug

df['date_of_admission'] = pd.to_datetime(df['date_of_admission'])
df['discharge_date'] = pd.to_datetime(df['discharge_date'],dayfirst=True)

df['length_of_stay'] = (df['discharge_date'] - df['date_of_admission']).dt.days
# TRANSFORM
df['cost_per_day'] = df['billing_amount'] / df['length_of_stay']

# LOAD
# engine = create_engine("mysql+pymysql://root:admin@mysql@localhost/healthcare_db")

engine = create_engine("mysql+pymysql://root:admin%40mysql@localhost:3306/healthcare_db")

df.to_sql("patient_data", con=engine, if_exists='replace', index=False)

print("ETL Completed!")