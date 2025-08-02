SHOW CREATE TABLE Pessoa;
select * from Pessoa;
SELECT 
    pj.codigo, pj.cnpj, 
    p.nome, p.telefone, p.rua, p.numero, p.cidade, p.estado
FROM 
    PessoaJuridica pj
JOIN 
    Pessoa p ON pj.codigo = p.codigo;
SELECT p.codigo, p.nome, p.telefone, p.rua, p.numero, p.cidade, p.estado, pf.rg, pf.cpf
FROM Pessoa p
JOIN PessoaFisica pf ON p.codigo = pf.codigo;
SHOW CREATE TABLE Conta;
SHOW CREATE TABLE Contaespecial;
SHOW CREATE TABLE Poupanca;
SELECT * FROM conta;
-- Mostra todas as contas especiais com seus limites
SELECT ce.numero, ce.limite, c.data_abertura, c.saldo, c.codigo_pessoa
FROM contaespecial ce
JOIN conta c ON ce.numero = c.numero;
SELECT p.numero, p.data_aniversario, c.saldo, c.data_abertura
FROM poupanca p
JOIN conta c ON p.numero = c.numero;
SELECT * FROM poupanca;
select * from conta;
SELECT * FROM movimento WHERE numero_conta = 1;
SELECT m.numero, m.valor, m.data, m.hora, t.nome AS tipo_nome
FROM movimento m
JOIN tipomovimento t ON m.codigo_tipo = t.codigo
WHERE m.numero_conta = 1;
-- Insere tipos de movimento (se ainda não tiver)
INSERT INTO tipomovimento (nome) VALUES ('Crédito'), ('Débito');

-- Insere um movimento de débito para a conta 1
INSERT INTO movimento (hora, data, valor, numero_conta, codigo_tipo) 
VALUES (CURTIME(), CURDATE(), 100.00, 1, (SELECT codigo FROM tipomovimento WHERE nome = 'Débito' LIMIT 1));

-- Mostrar todos os movimentos da conta 1
SELECT m.numero, m.hora, m.data, m.valor, t.nome AS tipo_movimento
FROM movimento m
JOIN tipomovimento t ON m.codigo_tipo = t.codigo
WHERE m.numero_conta = 1;

-- Mostrar movimentos ordenados por data e hora decrescente (mais recentes primeiro)
SELECT m.numero, m.hora, m.data, m.valor, t.nome AS tipo_movimento
FROM movimento m
JOIN tipomovimento t ON m.codigo_tipo = t.codigo
WHERE m.numero_conta = 1
ORDER BY m.data DESC, m.hora DESC;

