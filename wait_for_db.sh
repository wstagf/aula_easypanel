#!/usr/bin/env bash
set -e

: "${DB_HOST:=db}"
: "${DB_PORT:=5432}"
: "${DB_USER:=postgres}"
: "${DB_PASS:=}"
: "${DB_NAME:=postgres}"

echo "Aguardando o Postgres em ${DB_HOST}:${DB_PORT}..."

# tenta por até 60 vezes (aprox 60s)
for i in {1..60}; do
  if python - <<PYTHON_EOF
import sys, os, psycopg2
try:
    conn = psycopg2.connect(
        host=os.getenv("DB_HOST"),
        port=int(os.getenv("DB_PORT", "5432")),
        dbname=os.getenv("DB_NAME"),
        user=os.getenv("DB_USER"),
        password=os.getenv("DB_PASS"),
        connect_timeout=2
    )
    conn.close()
except Exception as e:
    sys.exit(1)
sys.exit(0)
PYTHON_EOF
  then
    echo "Postgres está disponível!"
    exit 0
  else
    echo "Aguardando... tentativa $i"
    sleep 1
  fi
done

echo "Erro: timeout esperando Postgres"
exit 1
