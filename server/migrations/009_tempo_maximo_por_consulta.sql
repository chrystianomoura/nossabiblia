-- 009_tempo_maximo_por_consulta.sql — nenhuma consulta do servidor passa de 15 s (protege a cota de computação da Neon).
-- Vai no papel, e não no pool do Node, porque o pooler da Neon pode recusar o parâmetro na abertura da conexão.
ALTER ROLE nb_app SET statement_timeout = '15s';
