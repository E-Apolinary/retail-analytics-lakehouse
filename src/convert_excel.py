import  pandas as pd
from pathlib import Path

#project root directory
BASE_DIR = Path(__file__).resolve().parent.parent

#input and output paths
RAW_DATA_DIR = BASE_DIR / 'data/raw'
PROCESSED_DATA_DIR = BASE_DIR / 'data/processed'

PROCESSED_DATA_DIR.mkdir(parents=True, exist_ok=True)


#read the excel sheets

sheets = pd.read_excel(RAW_DATA_DIR / 'online_retail_II.xlsx', sheet_name=None, dtype={'Invoice': str, 'StockCode': str, 'Customer ID': str})

#combining the sheets into a single dataframe
df = pd.concat(sheets.values(), ignore_index=True)

#export the combined dataframe to a CSV file
df.to_csv(PROCESSED_DATA_DIR / 'sales.csv', index=False)

print(df.shape)
