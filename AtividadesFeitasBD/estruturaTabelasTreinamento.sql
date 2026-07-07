CREATE DATABASE SISTEMA_DE_CAPACITACAO_E_TREINAMENTO_DPDF;
SHOW DATABASES;
USE SISTEMA_DE_CAPACITACAO_E_TREINAMENTO_DPDF;

CREATE TABLE candidatos (
	id_candidato INT PRIMARY KEY NOT NULL,
    nome VARCHAR (100),
    cpf VARCHAR (11),
    idade SMALLINT (2),
    sexo VARCHAR (10),
    email VARCHAR (100)
    );
    
CREATE TABLE treinamentos (
	id_treinamento INT PRIMARY KEY NOT NULL, 
    titulo_treinamento VARCHAR (50),
    local_treinamento VARCHAR (100),
    data_e_hora DATETIME,
    descricao_evento VARCHAR (100)
    );
    
CREATE TABLE inscricoes (
	id_inscricoes INT PRIMARY KEY NOT NULL,
	id_candidato INT NOT NULL,
	id_treinamento INT NOT NULL, 
    feedback_treinamento VARCHAR (100),
    nota INT (10),
    presenca BOOLEAN
);
    
    