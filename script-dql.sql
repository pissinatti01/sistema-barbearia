SELECT id, nome, categoria, duracao_min, preco
FROM servicos
ORDER BY preco ASC;

SELECT
    a.id AS agendamento_id,
    a.data_agendamento,
    h.hora_inicio,
    b.nome AS barbeiro,
    c.nome AS cliente,
    c.telefone,
    s.nome AS servico,
    s.preco,
    a.status
FROM agendamentos a
JOIN barbeiros b ON b.id = a.barbeiro_id
JOIN clientes c ON c.id = a.cliente_id
JOIN servicos s ON s.id = a.servico_id
JOIN horarios_disponiveis h ON h.id = a.horario_id
WHERE a.data_agendamento = CURRENT_DATE
ORDER BY h.hora_inicio;

SELECT h.id, h.hora_inicio
FROM horarios_disponiveis h
WHERE NOT EXISTS (
    SELECT 1
    FROM agendamentos a
    WHERE a.horario_id = h.id
      AND a.barbeiro_id = 1
      AND a.data_agendamento = CURRENT_DATE
      AND a.status <> 'CANCELADO'
)
ORDER BY h.hora_inicio;
