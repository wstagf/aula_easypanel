-- init.sql: cria tabela e insere dados de exemplo
CREATE TABLE IF NOT EXISTS minha_tabela (
    id serial PRIMARY KEY,
    nome varchar(100),
    valor integer
);

INSERT INTO minha_tabela (nome, valor) VALUES
  ('Alice', 10),
  ('Bob', 20),
  ('Carol', 30);