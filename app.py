# app.py
import os
import time
from dotenv import load_dotenv
import psycopg2

load_dotenv()  # carrega .env se presente

DB_HOST = os.getenv("DB_HOST", "db")
DB_PORT = int(os.getenv("DB_PORT", 5432))
DB_NAME = os.getenv("DB_NAME")
DB_USER = os.getenv("DB_USER")
DB_PASS = os.getenv("DB_PASS")
DB_TABLE = os.getenv("DB_TABLE", "minha_tabela")

def main():
    print(f"Conectando ao banco {DB_USER}@{DB_HOST}:{DB_PORT}/{DB_NAME} ...")
    conn = None
    try:
        conn = psycopg2.connect(
            host=DB_HOST,
            port=DB_PORT,
            dbname=DB_NAME,
            user=DB_USER,
            password=DB_PASS
        )
        cur = conn.cursor()
        cur.execute(f"SELECT * FROM {DB_TABLE};")
        rows = cur.fetchall()
        if not rows:
            print("Nenhuma linha retornada.")
        else:
            print(f"Resultados de SELECT * FROM {DB_TABLE}:")
            for r in rows:
                print(r)
        cur.close()
    except Exception as e:
        print("Erro ao consultar o banco:", e)
    finally:
        if conn:
            conn.close()

if __name__ == "__main__":
    # loop opcional: roda a consulta, dorme e repete (útil para logs contínuos)
    # aqui apenas uma execução:
    main()
