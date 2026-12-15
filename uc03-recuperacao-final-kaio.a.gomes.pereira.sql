-- Nome: Kaio Arthur Gomes Pereira
-- Turma: TEC.064.008

USE manutencao_industrial;

-- 1. Create: Inserir os 4 setores do Quadro 1
INSERT INTO setor (nome, galpao) VALUES
('Moagem', 'Galpão A'),
('Envase', 'Galpão B'),
('Rotulagem', 'Galpão B'),
('Laboratório', 'Galpão C');

-- 2. Create: Inserir as 4 máquinas do Quadro 2
INSERT INTO maquina (nome, ano_compra, setor_codigo) VALUES
('Moinho de frutas', 2018, 1),
('Envasadora automática', 2020, 2),
('Rotuladora', 2021, 3),
('Esteira transportadora', 2015, 2);

-- 3. Create: Inserir as 4 manutenções do Quadro 3
INSERT INTO manutencao (data_manutencao, tipo, custo, maquina_codigo) VALUES
('2026-10-05', 'Preventiva', 350.00, 1),
('2026-10-12', 'Corretiva', 1200.00, 2),
('2026-10-20', 'Preventiva', 280.00, 3),
('2026-11-03', 'Corretiva', 90.00, 1);

-- 4. Read: Mostrar todos os setores em ordem alfabética do nome
SELECT * FROM setor ORDER BY nome;

-- 5. Read: Mostrar o nome e o ano de compra das máquinas do setor 2
SELECT nome, ano_compra FROM maquina WHERE setor_codigo = 2;

-- 6. Read: Mostrar o número, a data e o custo das manutenções do tipo Corretiva
SELECT numero, data_manutencao, custo FROM manutencao WHERE tipo = 'Corretiva';

-- 7. Update: O setor 3 mudou para o Galpão C
UPDATE setor SET galpao = 'Galpão C' WHERE codigo = 3;

-- 8. Update: O ano de compra correto da máquina 1 é 2019
UPDATE maquina SET ano_compra = 2019 WHERE codigo = 1;

-- 9. Update: O custo correto da manutenção 2 é R$ 1.350.00
UPDATE manutencao SET custo = 1350.00 WHERE numero = 2;

-- 10. Delete: Apagar a manutenção 4, lançada por engano
DELETE FROM manutencao WHERE numero = 4;

-- 11. Delete: Apagar a máquina 4, que foi vendida
DELETE FROM maquina WHERE codigo = 4;

-- 12. Delete: Apagar o setor 4, que foi desativado
DELETE FROM setor WHERE codigo = 4;

-- 13. Conferência: SELECT * de cada uma das três tabelas
SELECT * FROM setor;
SELECT * FROM maquina;
SELECT * FROM manutencao;
