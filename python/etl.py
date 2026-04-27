from sqlalchemy import create_engine
from config.settings import DB_CONFIG
from config.log_config import *
import pandas as pd
from pgdb import *

CSV_TO_TABLE = {
    "users.csv": "stg.users_raw",
    "products.csv": "stg.products_raw",
    "orders.csv": "stg.orders_raw",
    "order_items.csv": "stg.order_items_raw",
    "reviews.csv": "stg.reviews_raw",
    "events.csv": "stg.events_raw",
}

def load_to_stg(csv_path: str, table_name: str, client):
    logger.info(f"Loading {csv_path} to {table_name}")
    
    df = pd.read_csv(csv_path)
    # преобразуем даты из строкового формата
    if (table_name == 'stg.orders_raw'): df['order_date'] = pd.to_datetime(df['order_date']).dt.date
    if (table_name == 'stg.events_raw'): df['event_timestamp'] = pd.to_datetime(df['event_timestamp'])
    if (table_name == "stg.users_raw"): df['signup_date'] = pd.to_datetime(df['signup_date']).dt.date
    if (table_name == "stg.reviews_raw"): df['review_date'] = pd.to_datetime(df['review_date']).dt.date
    try:
        client.command(f'TRUNCATE TABLE {table_name}')
        client.insert_df(table_name, df)
        
        logger.info(f"Inserted {len(df)} rows into {table_name}")
    except Exception as e:
        logger.error(f"Error inserted rows into {table_name}")
        logger.error(f"{e}")
        raise

def main():
    # Подключение к БД
    client = db_connection()
    
    # Загрузка данных из csv в staging слой БД
    try:
        logger.info("Connection successful!")
        for csv_file, table in CSV_TO_TABLE.items():
            load_to_stg(f"ecommerce_dataset/{csv_file}", table, client)
    except Exception as e:
        logger.error(f"ERROR: {e}")
        raise

    logger.info("All CSV files loaded into staging")

main()