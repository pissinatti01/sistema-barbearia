CREATE TABLE barbearias (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    regiao_referencia VARCHAR(150),
    hora_abertura TIME NOT NULL DEFAULT '14:00:00',
    hora_fechamento TIME NOT NULL DEFAULT '19:00:00',
    duracao_padrao_min INT NOT NULL DEFAULT 60
);

CREATE TABLE barbeiros (
    id SERIAL PRIMARY KEY,
    barbearia_id INT NOT NULL REFERENCES barbearias(id) ON DELETE CASCADE,
    nome VARCHAR(120) NOT NULL,
    especialidade VARCHAR(100),
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE servicos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE,
    categoria VARCHAR(30) NOT NULL CHECK (categoria IN ('CORTE', 'PINTURA')),
    duracao_min INT NOT NULL DEFAULT 60 CHECK (duracao_min > 0),
    preco DECIMAL(10, 2) NOT NULL DEFAULT 0.00 CHECK (preco >= 0)
);

CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(150)
);


CREATE TABLE horarios_disponiveis (
    id SERIAL PRIMARY KEY,
    hora_inicio TIME NOT NULL UNIQUE
);

CREATE TABLE agendamentos (
    id SERIAL PRIMARY KEY,
    barbeiro_id INT NOT NULL REFERENCES barbeiros(id),
    cliente_id INT NOT NULL REFERENCES clientes(id),
    servico_id INT NOT NULL REFERENCES servicos(id),
    data_agendamento DATE NOT NULL,
    horario_id INT NOT NULL REFERENCES horarios_disponiveis(id),
    status VARCHAR(20) NOT NULL DEFAULT 'CONFIRMADO'
        CHECK (status IN ('PENDENTE', 'CONFIRMADO', 'CONCLUIDO', 'CANCELADO')),
    criado_em TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT uq_barbeiro_data_horario UNIQUE (barbeiro_id, data_agendamento, horario_id)
);
