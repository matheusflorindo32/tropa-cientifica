-- Schema inicial do Observatório do Processo Seletivo IFES

CREATE TABLE IF NOT EXISTS documentos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    ano INTEGER NOT NULL,
    tipo_documento TEXT NOT NULL,
    processo_seletivo TEXT,
    titulo TEXT NOT NULL,
    fonte_url TEXT,
    arquivo_drive TEXT,
    observacoes TEXT,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS questoes (
    id TEXT PRIMARY KEY,
    ano INTEGER NOT NULL,
    processo_seletivo TEXT,
    curso_tipo TEXT,
    numero_questao INTEGER,
    disciplina TEXT,
    assunto TEXT,
    subassunto TEXT,
    enunciado_resumo TEXT,
    alternativa_correta TEXT,
    tipo_cobranca TEXT,
    dificuldade TEXT,
    exige_calculo BOOLEAN DEFAULT 0,
    exige_interpretacao BOOLEAN DEFAULT 0,
    possui_texto BOOLEAN DEFAULT 0,
    possui_grafico BOOLEAN DEFAULT 0,
    possui_tabela BOOLEAN DEFAULT 0,
    possui_imagem BOOLEAN DEFAULT 0,
    possui_experimento BOOLEAN DEFAULT 0,
    bncc_competencia TEXT,
    bncc_habilidade TEXT,
    tempo_estimado_min REAL,
    observacoes_pedagogicas TEXT,
    arquivo_prova TEXT,
    arquivo_gabarito TEXT,
    status_revisao TEXT DEFAULT 'Pendente',
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS revisoes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    questao_id TEXT NOT NULL,
    revisor TEXT,
    parecer TEXT,
    status TEXT,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (questao_id) REFERENCES questoes(id)
);

CREATE TABLE IF NOT EXISTS analises_anuais (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    ano INTEGER NOT NULL,
    disciplina TEXT,
    total_questoes INTEGER,
    principais_assuntos TEXT,
    observacoes TEXT,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
