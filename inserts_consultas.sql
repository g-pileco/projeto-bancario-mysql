INSERT INTO clientes (nome, cpf, data_nascimento, cidade, estado, data_cadastro, tipo_cliente)
VALUES 
	('Rogério', '111.111.111-11', '2000-02-20', 'Barueri', 'SP', '2020-09-30', 'PF'), 
    ('Andreia', '222.222.222-22', '1990-05-23', 'Fortaleza', 'CE', '2021-10-02', 'PJ'), 
    ('Carlos', '333.333.333-33', '2007-05-10', 'Quadra', 'SP', '2026-10-31', 'PF');

INSERT INTO contas (id_cliente, agencia, tipo_conta, saldo, data_abertura, numero_conta, status_conta)
VALUES 
	(1, '123456', 'corrente', 1000.00, '2020-09-30', '00001', 'ativa'), 
    (2, '738120', 'poupanca', 20000.00, '2020-09-30', '00002', 'ativa'), 
    (3, '923408', 'poupanca', 500.00, '2020-09-30', '00003', 'ativa');

INSERT INTO categorias (nome_categoria, descricao)
VALUES 
	('alimentacao', 'categoria destinada a alimentacao'), 
	('transporte', 'categoria destinada a transporte'), 
	('moradia', 'categoria destinada a moradia'), 
	('transferencia', 'categoria destinada a transferencias'), 
	('salario', 'categoria destinada a salários'), 
	('investimentos', 'categoria destinada a investimentos');
    
INSERT INTO transacoes(id_conta, id_categoria, valor, tipo_transacao, data_transacao, descricao)
VALUES
	(1, 6, 100.00, 'saida', '2026-09-30 00:00:00', 'investimento do mês realizado - setembro'),
    (1, 5, 4500.00, 'entrada', '2026-10-05 05:00:00', 'pagamento realizado - outubro'),
    (1, 1, 70.00, 'saida', '2026-09-30 10:00:00', 'pagamento no restaurante realizado'),
    (1, 5, 4500.00, 'entrada', '2026-11-05 05:00:00', 'pagamento realizado - novembro'),
    (2, 5, 7000.00, 'entrada', '2026-12-05 05:00:00', 'pagamento realizado - dezembro'),
    (2, 6, 1200.00, 'saida', '2026-11-30 20:00:00', 'investimento do mês realizado - novembro'),
    (2, 2, 600.00, 'saida', '2026-12-06 08:00:00', 'bilhete do onibus recarregado - dezembro'),
    (3, 5, 2500.00, 'entrada', '2026-08-05 05:00:00', 'pagamento realizado - agosto'),
    (3, 6, 1000.00, 'saida', '2026-08-06 02:00:00', 'investimento do mês realizado - agosto');
    
-- CONSULTAS PARA VER TUDO DE CADA TABELA
SELECT * from clientes;
SELECT * from contas;
SELECT * from categorias;
SELECT * from transacoes;

-- CONSULTA PARA VER O NOME DE CADA CLIENTE, AGENCIA E NUMERO DA CONTA
SELECT clientes.nome, contas.agencia, contas.numero_conta
FROM clientes
INNER JOIN contas 
ON contas.id_cliente = clientes.id_cliente;

-- CONSULTA PARA VER O VALOR DE CADA TRANSAÇÃO FEITA POR CADA CLIENTE E O SEU NÚMERO DE CONTA
SELECT c.nome, co.numero_conta, t.valor
FROM transacoes as t
INNER JOIN contas as co
ON t.id_conta = co.id_conta
INNER JOIN clientes as c
ON co.id_cliente = c.id_cliente;

-- RESULTADO BRUTO DE TODOS OS CLIENTES
SELECT c.nome, SUM(t.valor) as 'soma do valor das transações'
FROM transacoes as t
INNER JOIN contas as co
ON t.id_conta = co.id_conta
INNER JOIN clientes as c
ON co.id_cliente = c.id_cliente
GROUP BY c.id_cliente;

-- RESULTADO LIQUIDO DE TODOS OS CLIENTES
SELECT c.nome, SUM(
CASE 
	WHEN t.tipo_transacao = 'entrada' THEN t.valor
    WHEN t.tipo_transacao = 'saida' THEN -t.valor
END) as 'saldo de transações (saida e entrada)'
FROM transacoes as t
INNER JOIN contas as co
ON t.id_conta = co.id_conta
INNER JOIN clientes as c
ON co.id_cliente = c.id_cliente
GROUP BY c.nome, c.id_cliente;

-- CONSULTA PARA VER QUAIS CLIENTES TEM RESULTADO LIQUIDO MAIOR QUE 5000
SELECT c.nome, SUM(
CASE 
	WHEN t.tipo_transacao = 'entrada' THEN t.valor
    WHEN t.tipo_transacao = 'saida' THEN -t.valor
END) as resultado_liquido
FROM transacoes as t
INNER JOIN contas as co
ON t.id_conta = co.id_conta
INNER JOIN clientes as c
ON co.id_cliente = c.id_cliente
GROUP BY c.nome, c.id_cliente
HAVING resultado_liquido > 5000.00;
