CREATE TABLE Perfil (
    CPF VARCHAR(14) PRIMARY KEY,
    Nome_completo VARCHAR(150) NOT NULL,
    Email VARCHAR(120) NOT NULL,
    Telefone VARCHAR(20),
    Senha VARCHAR(255) NOT NULL,
    Endereco VARCHAR(255),
    Data_nascimento DATE
);

CREATE TABLE Setor (
    Numero INT PRIMARY KEY,
    Tipo VARCHAR(80) NOT NULL
);

CREATE TABLE Categoria (
    Nome VARCHAR(80) PRIMARY KEY,
    Tempo_limite INT,
    Prioridade VARCHAR(30)
);

CREATE TABLE Ponto_monitoramento (
    ID SERIAL PRIMARY KEY,
    Nome VARCHAR(120) NOT NULL,
    Coordenadas VARCHAR(100),
    Data_instalacao DATE,
    Status VARCHAR(40)
);

CREATE TABLE Cidadao (
    CPF VARCHAR(14) PRIMARY KEY,
    Numero_colaboracoes INT DEFAULT 0,
    CONSTRAINT fk_cidadao_perfil FOREIGN KEY (CPF) REFERENCES Perfil(CPF) ON DELETE CASCADE
);

CREATE TABLE Administrador (
    CPF VARCHAR(14) PRIMARY KEY,
    Email_institucional VARCHAR(120) NOT NULL,
    Setor_administrativo VARCHAR(100),
    CONSTRAINT fk_admin_perfil FOREIGN KEY (CPF) REFERENCES Perfil(CPF) ON DELETE CASCADE
);

CREATE TABLE Agente (
    CPF VARCHAR(14) PRIMARY KEY,
    Matricula_funcional VARCHAR(40) NOT NULL,
    Email_institucional VARCHAR(120) NOT NULL,
    Setor_numero INT,
    Nivel_acesso VARCHAR(40),
    CONSTRAINT fk_agente_perfil FOREIGN KEY (CPF) REFERENCES Perfil(CPF) ON DELETE CASCADE,
    CONSTRAINT fk_agente_setor FOREIGN KEY (Setor_numero) REFERENCES Setor(Numero)
);

CREATE TABLE Ocorrencia (
    ID SERIAL PRIMARY KEY,
    Titulo VARCHAR(150) NOT NULL,
    Descricao TEXT,
    Data DATE,
    Horario VARCHAR(20),
    Coordenadas VARCHAR(100),
    Ponto_referencia VARCHAR(150),
    Categoria_nome VARCHAR(80),
    CPF_autor VARCHAR(14),
    CONSTRAINT fk_ocorrencia_categoria FOREIGN KEY (Categoria_nome) REFERENCES Categoria(Nome),
    CONSTRAINT fk_ocorrencia_autor FOREIGN KEY (CPF_autor) REFERENCES Perfil(CPF)
);

CREATE TABLE Observacao (
    ID SERIAL PRIMARY KEY,
    ID_ocorrencia INT NOT NULL,
    CPF_autor VARCHAR(14) NOT NULL,
    Texto_observacao TEXT NOT NULL,
    Data DATE,
    Horario VARCHAR(20),
    CONSTRAINT fk_obs_ocorrencia FOREIGN KEY (ID_ocorrencia) REFERENCES Ocorrencia(ID) ON DELETE CASCADE,
    CONSTRAINT fk_obs_autor FOREIGN KEY (CPF_autor) REFERENCES Perfil(CPF)
);

CREATE TABLE Medicao (
    ID SERIAL PRIMARY KEY,
    ID_ocorrencia INT,
    ID_ponto INT NOT NULL,
    Responsavel_CPF VARCHAR(14),
    Valor FLOAT NOT NULL,
    Unidade VARCHAR(30),
    Data DATE,
    Horario VARCHAR(20),
    CONSTRAINT fk_medicao_ocorrencia FOREIGN KEY (ID_ocorrencia) REFERENCES Ocorrencia(ID),
    CONSTRAINT fk_medicao_ponto FOREIGN KEY (ID_ponto) REFERENCES Ponto_monitoramento(ID),
    CONSTRAINT fk_medicao_agente FOREIGN KEY (Responsavel_CPF) REFERENCES Agente(CPF)
);

CREATE TABLE Relatorio (
    ID SERIAL PRIMARY KEY,
    ID_ocorrencia INT NOT NULL,
    CPF_agente VARCHAR(14) NOT NULL,
    Status VARCHAR(40),
    Constatacao TEXT,
    Auto VARCHAR(100),
    Data DATE,
    Horario VARCHAR(20),
    CONSTRAINT fk_relatorio_ocorrencia FOREIGN KEY (ID_ocorrencia) REFERENCES Ocorrencia(ID) ON DELETE CASCADE,
    CONSTRAINT fk_relatorio_agente FOREIGN KEY (CPF_agente) REFERENCES Agente(CPF)
);

CREATE TABLE Historico (
    ID SERIAL PRIMARY KEY,
    ID_ocorrencia INT NOT NULL,
    CPF_agente VARCHAR(14),
    Status_anterior VARCHAR(40),
    Novo_status VARCHAR(40) NOT NULL,
    Justificativa TEXT,
    Data DATE,
    Hora VARCHAR(20),
    CONSTRAINT fk_historico_ocorrencia FOREIGN KEY (ID_ocorrencia) REFERENCES Ocorrencia(ID) ON DELETE CASCADE,
    CONSTRAINT fk_historico_agente FOREIGN KEY (CPF_agente) REFERENCES Agente(CPF)
);
