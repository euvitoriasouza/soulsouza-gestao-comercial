DROP DATABASE IF EXISTS soulsouza;

CREATE DATABASE soulsouza;
USE soulsouza;
/*CRIANDO TABELAS*/

CREATE TABLE Vendedor (
    id_Vendedor INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(45) NOT NULL
);

CREATE TABLE Indicador (
id_Indicador	INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
Nome			VARCHAR (45) NOT NULL,
Unidade_medida	VARCHAR (30) NOT NULL
);

CREATE TABLE meta (
id_Meta			INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
Objetivo		DECIMAL(12,2) NOT NULL,
Mes_referencia	DATE NOT NULL,
id_Vendedor 	INT NOT NULL,
id_Indicador	INT NOT NULL,
FOREIGN KEY (id_Vendedor) REFERENCES Vendedor (id_Vendedor),
FOREIGN KEY (id_Indicador) REFERENCES Indicador (id_Indicador),
UNIQUE (Mes_referencia, id_Vendedor, id_Indicador)
);

CREATE TABLE resultado (
id_Resultado		INT	 	PRIMARY KEY NOT NULL AUTO_INCREMENT,
id_Meta				INT 	NOT NULL,
Data_resultado		DATE 	NOT NULL,
Resultado_acumulado	DECIMAL (12,2) NOT NULL,
FOREIGN KEY (id_Meta) REFERENCES meta (id_Meta)
);
/*POVOANDO TABELAS*/

INSERT INTO Vendedor (Nome)
VALUES 	('Vitoria'),
		('Julie'),
        ('Cristina'),
        ('Nadir'),
        ('Walter'),
        ('Frederico');
        

SELECT * FROM Vendedor;

INSERT INTO Indicador (Nome, Unidade_medida)
VALUES 	('Faturamento', 'R$'),
		('Cobertura Multipla', 'Clientes'),
        ('Manteiga Président', 'Clientes'),
        ('Queijo Président',   'Clientes'),
        ('Novos Clientes',     'Clientes'),
        ('Leites UHT',		   'Clientes');
				
INSERT INTO meta (Objetivo, Mes_referencia, id_Vendedor, id_Indicador)
VALUES 	(180000.00, '2026-12-01', 3, 1),
		(150000.00, '2026-12-01', 1, 1),
        (80, '2026-12-01', 2, 2),
        (100, '2026-12-01',4, 3),
        (90, '2026-12-01',5, 4),
        (120, '2026-12-01',6, 6);
 
 INSERT INTO resultado (id_Meta, Data_resultado, Resultado_acumulado)
 VALUES (2, '2026-12-07', 50000.00),
		(1,	'2026-12-07', 45000.00),
        (3,	'2026-12-07',	25    ),
        (4,	'2026-12-07',   30	  ),
        (5,	'2026-12-07',	20    ),
        (6,	'2026-12-07',	35	  ); 	
		
 /*CONSULTAS DAS TABELAS*/
 
 SELECT * FROM Vendedor;
 
SELECT * FROM Vendedor
WHERE id_Vendedor =3;

SELECT * FROM Indicador;

SELECT * FROM Indicador
WHERE id_Indicador = 3;


SELECT * FROM meta;

SELECT * FROM meta
WHERE id_Meta = 1;


SELECT * FROM resultado;

SELECT * FROM resultado
WHERE id_Meta = 1;

/*ATUALIZAÇÃO DOS REGISTROS*/

UPDATE Vendedor
SET Nome = 'Vitória'
WHERE id_Vendedor = 1;

UPDATE Indicador
SET Nome = 'Cobertura Múltipla'
WHERE id_Indicador = 2;

UPDATE meta
SET Objetivo = 190000.00
WHERE id_Meta = 1;

UPDATE resultado
SET Resultado_acumulado = 48000.00
WHERE id_Resultado = 2;

/*EXCLUSÃO DOS REGISTROS*/


DELETE FROM resultado
WHERE id_Meta = 6;

DELETE FROM meta
WHERE id_Meta = 6;

DELETE FROM Vendedor
WHERE id_Vendedor = 6;

DELETE FROM Indicador
WHERE id_Indicador = 6;