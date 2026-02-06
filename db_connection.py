import mysql.connector

def get_connection():
    try:
        print(">>> Tentando conectar no MySQL...")
        conn = mysql.connector.connect(
            host="localhost",
            user="root",
            password="I6x8h5c9@",
            database="escola_portfolio",
            port=3306
        )
        print(">>> Conexão criada com sucesso")
        return conn

    except Exception as err:
        print(">>> ERRO REAL DO MYSQL:", repr(err))
        return None
