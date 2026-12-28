CREATE DATABASE IF NOT EXISTS projeto_bancario;
USE projeto_bancario;

CREATE TABLE IF NOT EXISTS clientes(
	id_cliente bigint primary key auto_increment,
    nome text not null,
    cpf varchar(14) not null unique,
    data_nascimento date not null,
    cidade varchar(50) not null,
    estado char(2) not null,
    data_cadastro date not null,
    tipo_cliente char(2) not null CHECK (tipo_cliente IN ('PF', 'PJ')));
    
CREATE TABLE IF NOT EXISTS contas(
	id_conta bigint primary key auto_increment,
    id_cliente bigint not null,
    agencia char(6) not null,
    tipo_conta varchar(8) not null CHECK (tipo_conta IN ('poupanca', 'corrente')),
    saldo decimal(10, 2) not null CHECK (saldo > 0),
    data_abertura date not null,
    numero_conta char(5) not null,
    status_conta enum('ativa', 'inativa', 'encerrada') DEFAULT ('ativa'),
    UNIQUE (agencia, numero_conta),
    FOREIGN KEY(id_cliente) REFERENCES clientes (id_cliente));
    
CREATE TABLE IF NOT EXISTS categorias(
	id_categoria bigint primary key auto_increment,
    nome_categoria varchar(20) not null unique,
    descricao text not null);
    
CREATE TABLE IF NOT EXISTS transacoes(
	id_transacao bigint primary key auto_increment,
    id_conta bigint not null,
    id_categoria bigint not null,
    valor decimal(10, 2) not null CHECK (valor > 0),
    tipo_transacao enum('entrada', 'saida') not null,
    data_transacao timestamp not null,
    descricao text not null,
    FOREIGN KEY (id_conta) REFERENCES contas(id_conta),
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria));
    