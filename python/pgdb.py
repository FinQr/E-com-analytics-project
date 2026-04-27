import clickhouse_connect
from config.settings import DB_CONFIG
from config.log_config import *

def db_connection():
    try:
        # пытаемся подключиться к базе данных
        client = clickhouse_connect.get_client(
            host=DB_CONFIG['host'], port=DB_CONFIG['port'], username=DB_CONFIG['user'], password=DB_CONFIG['password'])
        logger.info('Correct connection to db')
        return client
    except Exception as e:
        # в случае сбоя подключения будет выведено сообщение
        logger.error(f'Failed to connect to DB: {e}')