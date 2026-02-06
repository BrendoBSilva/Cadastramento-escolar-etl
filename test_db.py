from db_connection import get_connection

conn = get_connection()

if conn:
    print("✅ Conexão OK")
    conn.close()
else:
    print("❌ Falha na conexão")
