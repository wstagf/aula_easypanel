FROM python:3.11-slim

# variáveis de ambiente
ENV PYTHONUNBUFFERED=1
WORKDIR /app

# Instala dependências do sistema necessárias para psycopg2 (ou use psycopg-binary)
RUN apt-get update && apt-get install -y gcc libpq-dev make curl \
    && rm -rf /var/lib/apt/lists/*

# Copia requirements e instala
COPY requirements.txt /app/requirements.txt
RUN pip install --upgrade pip \
    && pip install -r /app/requirements.txt

# Copia app
COPY . /app

# Torna o script executável
RUN chmod +x /app/wait_for_db.sh

# Comando padrão
CMD ["/bin/bash", "-c", "/app/wait_for_db.sh && python /app/app.py"]
