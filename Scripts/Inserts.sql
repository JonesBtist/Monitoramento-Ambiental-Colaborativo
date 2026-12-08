BEGIN;

-- 1. Tabelas independentes
INSERT INTO perfil (cpf, nome_completo, email, telefone, senha, endereco, data_nascimento) VALUES
('111.111.111-11', 'Ana Beatriz Souza', 'ana.souza@email.com', '(85) 99101-1001', 'hash_senha_01', 'Rua das Flores, 120, Centro', '1995-04-12'),
('222.222.222-22', 'Carlos Eduardo Lima', 'carlos.lima@email.com', '(85) 99102-2002', 'hash_senha_02', 'Av. Beira Mar, 450, Meireles', '1990-09-23'),
('333.333.333-33', 'Mariana Costa Silva', 'mariana.silva@email.com', '(85) 99103-3003', 'hash_senha_03', 'Rua Padre Valdevino, 88, Aldeota', '1998-01-15'),
('444.444.444-44', 'Roberto Almeida Rocha', 'roberto.rocha@org.gov.br', '(85) 99201-4004', 'hash_senha_04', 'Rua Silva Paulet, 310, Aldeota', '1985-07-30'),
('555.555.555-55', 'Fernanda Oliveira Dias', 'fernanda.dias@org.gov.br', '(85) 99202-5005', 'hash_senha_05', 'Av. Washington Soares, 1500, Edson Queiroz', '1988-11-05'),
('666.666.666-66', 'Lucas Mendes Ferreira', 'lucas.ferreira@org.gov.br', '(85) 99301-6006', 'hash_senha_06', 'Rua Jose Vilar, 740, Dionisio Torres', '1992-03-19'),
('777.777.777-77', 'Juliana Nogueira Gomes', 'juliana.gomes@org.gov.br', '(85) 99302-7007', 'hash_senha_07', 'Av. Pontes Vieira, 920, Sao Joao do Tauape', '1991-08-27'),
('888.888.888-88', 'Thiago Barbosa Santos', 'thiago.santos@org.gov.br', '(85) 99303-8008', 'hash_senha_08', 'Rua Carolina Sucupira, 55, Fatima', '1987-12-10' ) ON CONFLICT DO NOTHING;

INSERT INTO setor (numero, tipo) VALUES
(1, 'Fiscalizacao Ambiental'),
(2, 'Recursos Hidricos e Saneamento'),
(3, 'Monitoramento Atmosferico e Sonoro'),
(4, 'Gestao de Residuos Solidos' ) ON CONFLICT DO NOTHING;

INSERT INTO categoria (nome, tempo_limite, prioridade) VALUES
('Descarte Irregular de Residuos', 48, 'Media'),
('Poluicao Hidrica', 12, 'Alta'),
('Poluicao Sonora', 24, 'Baixa'),
('Queimada Urbana', 6, 'Critica'),
('Vazamento de Esgoto', 18, 'Alta' ) ON CONFLICT DO NOTHING;

INSERT INTO ponto_monitoramento (id, nome, coordenadas, data_instalacao, status) VALUES
(1, 'Estacao Rio Coco - Ponte', '-3.7489, -38.4892', '2024-02-10', 'Ativo'),
(2, 'Estacao Lagoa da Parangaba', '-3.7764, -38.5621', '2024-05-18', 'Ativo'),
(3, 'Sensor Parque do Coco Norte', '-3.7412, -38.4850', '2025-01-22', 'Ativo'),
(4, 'Estacao Distrito Industrial', '-3.8710, -38.6154', '2023-11-03', 'Manutencao' ) ON CONFLICT DO NOTHING;

-- 2. Especializacoes de Perfil (Cidadao, Administrador, Agente)
INSERT INTO cidadao (cpf, numero_colaboracoes) VALUES
('111.111.111-11', 3),
('222.222.222-22', 2),
('333.333.333-33', 1 ) ON CONFLICT DO NOTHING;

INSERT INTO administrador (cpf, email_institucional, setor_administrativo) VALUES
('444.444.444-44', 'roberto.admin@meioambiente.gov.br', 'Coordenacao Geral de Fiscalizacao'),
('555.555.555-55', 'fernanda.admin@meioambiente.gov.br', 'Diretoria de Monitoramento Ambiental' ) ON CONFLICT DO NOTHING;

INSERT INTO agente (cpf, matricula_funcional, email_institucional, setor_numero, nivel_acesso) VALUES
('666.666.666-66', 'MAT-2021-041', 'lucas.agente@meioambiente.gov.br', 2, 'Senior'),
('777.777.777-77', 'MAT-2022-118', 'juliana.agente@meioambiente.gov.br', 1, 'Pleno'),
('888.888.888-88', 'MAT-2023-205', 'thiago.agente@meioambiente.gov.br', 3, 'Pleno' ) ON CONFLICT DO NOTHING;

-- 3. Ocorrencias
INSERT INTO ocorrencia (id, titulo, descricao, data, horario, coordenadas, ponto_referencia, categoria_nome, cpf_autor) VALUES
(1, 'Lancamento de efluente escuro no rio', 'Agua apresentando coloracao escura e forte odor proximo a galeria pluvial.', '2026-11-10', '08:45', '-3.7491, -38.4895', 'Proximo a ponte da Av. Sebastiao de Abreu', 'Poluicao Hidrica', '111.111.111-11'),
(2, 'Acumulo de entulho em calcada', 'Entulho de construcao civil bloqueando a passagem de pedestres e bueiros.', '2026-11-12', '14:20', '-3.7750, -38.5610', 'Esquina com terminal da Parangaba', 'Descarte Irregular de Residuos', '222.222.222-22'),
(3, 'Fumaca intensa em terreno baldio', 'Queima de restos de poda e plasticos gerando fumaca densa na vizinhanca.', '2026-11-15', '17:10', '-3.7420, -38.4861', 'Atras da trilha norte do parque', 'Queimada Urbana', '333.333.333-33'),
(4, 'Extravasamento de poco de visita', 'Esgoto a ceu aberto escorrendo pela via publica ha dois dias.', '2026-11-18', '09:30', '-3.7772, -38.5633', 'Em frente a praca central da Parangaba', 'Vazamento de Esgoto', '111.111.111-11'),
(5, 'Ruido excessivo durante a madrugada', 'Equipamento industrial operando acima do limite permitido apos as 23h.', '2026-11-20', '00:15', '-3.8705, -38.6149', 'Galpao proximo a entrada do Distrito Industrial', 'Poluicao Sonora', '222.222.222-22' ) ON CONFLICT DO NOTHING;

-- 4. Tabelas vinculadas a Ocorrencia, Ponto_monitoramento e Agente
INSERT INTO observacao (id, id_ocorrencia, cpf_autor, texto_observacao, data, horario) VALUES
(1, 1, '111.111.111-11', 'O fluxo do liquido aumentou no periodo da manha.', '2026-11-10', '09:15'),
(2, 1, '666.666.666-66', 'Equipe em deslocamento para coleta de amostra na estacao proxima.', '2026-11-10', '10:05'),
(3, 2, '222.222.222-22', 'Caminhao nao identificado descarregou o material durante a noite.', '2026-11-12', '14:35'),
(4, 3, '777.777.777-77', 'Foco controlado com apoio da brigada local; area isolada.', '2026-11-15', '18:00' ) ON CONFLICT DO NOTHING;

INSERT INTO medicao (id, id_ocorrencia, id_ponto, responsavel_cpf, valor, unidade, data, horario) VALUES
(1, 1, 1, '666.666.666-66', 3.2, 'mg/L (Oxigenio Dissolvido)', '2026-11-10', '10:30'),
(2, 1, 1, '666.666.666-66', 8.9, 'pH', '2026-11-10', '10:35'),
(3, 4, 2, '666.666.666-66', 450.0, 'NTU (Turbidez)', '2026-11-18', '11:10'),
(4, 3, 3, '888.888.888-88', 112.5, 'ug/m3 (PM2.5)', '2026-11-15', '17:45'),
(5, 5, 4, '888.888.888-88', 78.4, 'dB(A)', '2026-11-20', '01:00' ) ON CONFLICT DO NOTHING;

INSERT INTO relatorio (id, id_ocorrencia, cpf_agente, status, constatacao, auto, data, horario) VALUES
(1, 1, '666.666.666-66', 'Concluido', 'Constatado lancamento irregular de efluente sem tratamento previo.', 'AUTO-2026-001', '2026-11-11', '16:00'),
(2, 2, '777.777.777-77', 'Em Andamento', 'Residuos solidos identificados; responsavel notificado para remocao em 48h.', 'NOTIF-2026-014', '2026-11-13', '11:20'),
(3, 3, '777.777.777-77', 'Concluido', 'Queima de biomassa e residuos plasticos em area urbana.', 'AUTO-2026-002', '2026-11-16', '09:40'),
(4, 4, '666.666.666-66', 'Em Andamento', 'Acionada companhia de saneamento para desobstrucao da rede.', 'SOLIC-2026-009', '2026-11-18', '15:10' ) ON CONFLICT DO NOTHING;

INSERT INTO historico (id, id_ocorrencia, cpf_agente, status_anterior, novo_status, justificativa, data, hora) VALUES
(1, 1, '666.666.666-66', 'Aberta', 'Em Analise', 'Vistoria tecnica iniciada no ponto de monitoramento do Rio Coco.', '2026-11-10', '10:30'),
(2, 1, '666.666.666-66', 'Em Analise', 'Concluida', 'Auto de infracao lavrado e efluente estancado.', '2026-11-11', '16:05'),
(3, 2, '777.777.777-77', 'Aberta', 'Em Analise', 'Notificacao entregue ao proprietario do imovel lindeiro.', '2026-11-13', '11:25'),
(4, 3, '777.777.777-77', 'Aberta', 'Concluida', 'Foco extinto e auto lavrado contra o responsavel.', '2026-11-16', '09:45'),
(5, 4, '666.666.666-66', 'Aberta', 'Em Analise', 'Equipe de saneamento acionada em carater de urgencia.', '2026-11-18', '15:15' ) ON CONFLICT DO NOTHING;

-- Ajusta as sequencias SERIAL para que novas insercoes via CRUD nao deem conflito de ID
SELECT setval(pg_get_serial_sequence('ponto_monitoramento', 'id'), COALESCE(MAX(id), 1)) FROM ponto_monitoramento;
SELECT setval(pg_get_serial_sequence('ocorrencia', 'id'), COALESCE(MAX(id), 1)) FROM ocorrencia;
SELECT setval(pg_get_serial_sequence('observacao', 'id'), COALESCE(MAX(id), 1)) FROM observacao;
SELECT setval(pg_get_serial_sequence('medicao', 'id'), COALESCE(MAX(id), 1)) FROM medicao;
SELECT setval(pg_get_serial_sequence('relatorio', 'id'), COALESCE(MAX(id), 1)) FROM relatorio;
SELECT setval(pg_get_serial_sequence('historico', 'id'), COALESCE(MAX(id), 1)) FROM historico;

COMMIT;
