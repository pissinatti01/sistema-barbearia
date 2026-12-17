INSERT INTO barbearias (nome, regiao_referencia, hora_abertura, hora_fechamento, duracao_padrao_min)
VALUES ('Barbearia Igor Varela', 'Próxima à Av. Maria Lacerda', '14:00:00', '19:00:00', 60);

INSERT INTO barbeiros (barbearia_id, nome, especialidade)
VALUES (1, 'Igor Varela', 'Low Fade, Mid Fade, Americano, Social e Pintura');

INSERT INTO servicos (nome, categoria, duracao_min, preco) VALUES
    ('Low Fade', 'CORTE', 60, 35.00),
    ('Mid Fade', 'CORTE', 60, 35.00),
    ('Americano', 'CORTE', 60, 30.00),
    ('Social', 'CORTE', 60, 30.00),
    ('Pintura', 'PINTURA', 60, 50.00);

INSERT INTO horarios_disponiveis (hora_inicio) VALUES
    ('14:00:00'),
    ('15:00:00'),
    ('16:00:00'),
    ('17:00:00'),
    ('18:00:00'),
    ('19:00:00');
