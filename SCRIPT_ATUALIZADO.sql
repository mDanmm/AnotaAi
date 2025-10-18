CREATE DATABASE bd_anota_ai_senac;

USE bd_anota_ai_senac;

CREATE TABLE tb_usuario(
			id_usuario		INT AUTO_INCREMENT PRIMARY KEY,
            nome			VARCHAR(255)		NOT NULL,
            email			varchar(255)		NOT NULL 	UNIQUE,
            senha			varchar(100)		NOT NULL,
            data_nasc		date				NOT NULL
);

CREATE TABLE tb_anotacao(
			id_anotacao			INT AUTO_INCREMENT PRIMARY KEY,
			descricao			VARCHAR(500)		NOT NULL,
            data_da_criacao			DATE			NOT NULL,
			data_da_finalizacao		DATE			NOT NULL,
			id_usuario				INT				NULL,
            
foreign key(id_usuario) references tb_usuario(id_usuario)
);

INSERT INTO tb_usuario(nome,email,senha,data_nasc)
VALUES
	(
    'daniel',
    'danie@daniel.com',
    '1234',
    '2025-10-20'),
	(
    'joela',
    'joel@joela.com',
    '7894',
    '2025-10-22');

  SELECT*FROM tb_usuario; 
    
INSERT INTO tb_anotacao(descricao, data_da_criacao, data_da_finalizacao, id_usuario)
VALUES
	(
	'anota ai',
    '2025-10-25',
    NULL,
    1),
    
	('limpar_banheiro',
    '2022-10-25',
    NULL,
    2);
    SELECT*FROM tb_anotacao; 
