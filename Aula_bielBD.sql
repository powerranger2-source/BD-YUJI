-- LIMPANDO O AMBIENTE CASO JÁ EXISTA (Garante que o script pode ser rodado várias vezes)
DROP TABLE IF EXISTS jogo;

-- CRIANDO A TABELA COM REGRAS E MNEMÓNICOS (DDL)
CREATE TABLE jogo (
    id_jogo INTEGER PRIMARY KEY AUTOINCREMENT,
    nm_jogo VARCHAR(100) NOT NULL,
    ds_categoria VARCHAR(50) NOT NULL,
    vlr_preco DECIMAL(10,2) NOT NULL,
    qtd_copias_vendidas INT DEFAULT 0
);

-- POPULANDO O BANCO COM UMA MASSA DE DADOS REALISTA (DML)
INSERT INTO jogo (nm_jogo, ds_categoria, vlr_preco, qtd_copias_vendidas) VALUES 
('Elden Ring', 'RPG', 250.00, 55),
('FIFA 26', 'Esporte', 350.00, 120),
('Cyberpunk 2077', 'RPG', 199.90, 38),
('Minecraft', 'Sobrevivência', 99.00, 540),
('Street Fighter 6', 'Luta', 299.00, 18),
('The Witcher 3', 'RPG', 79.90, 310),
('Grand Theft Auto V', 'Ação', 149.90, 850),
('Red Dead Redemption 2', 'Ação', 249.90, 420),
('Mortal Kombat 1', 'Luta', 279.90, 25),
('Resident Evil 4 Remake', 'Terror', 200.00, 65),
('Hollow Knight', 'Metroidvania', 45.00, 150),
('Stardew Valley', 'Simulação', 30.00, 280),
('Forza Horizon 5', 'Corrida', 249.00, 95),
('Gran Turismo 7', 'Corrida', 299.00, 70),
('Counter-Strike 2', 'Tiro', 0.00, 1200),
('Valorant', 'Tiro', 0.00, 980),
('God of War Ragnarok', 'Ação', 299.90, 180),
('Baldurs Gate 3', 'RPG', 199.99, 210),
('Terraria', 'Sobrevivência', 40.00, 340),
('Outlast', 'Terror', 35.00, 85);

SELECT * FROM jogo
WHERE ds_categoria = "RPG"

SELECT * FROM jogo
ORDER BY nm_jogo DESC

SELECT * FROM jogo ORDER BY vlr_preco DESC

--ATIVIDADE

--FAÇA UMA CONSULTA QUE MOSTRE APENAS O NOME DO JOGO E CATEGORIA
DROP TABLE IF EXISTS jogo;

CREATE TABLE jogo (
   
    nm_jogo VARCHAR(100) NOT NULL,
    ds_categoria VARCHAR(50) NOT NULL,
    
);

-- POPULANDO O BANCO COM UMA MASSA DE DADOS REALISTA (DML)

--consulta onde o nome e reco do produto
SELECT nm_jogo, ds_categoria FROM jogo	

--O GERENTE QUER UMA LISTA APENAS DOS JOGOS QUE CUSTAM MAIS DE 200 PILA
SELECT nm_jogo, vlr_preco
FROM jogo
WHERE vlr_preco > 200;


--FILTRE A TABELA PARA EXIBIR  APENAS OS JOGOS DE LUTTA 

SELECT *
FROM jogo
WHERE ds_categoria = 'Luta';

--MOSTRE APENAS OS JOGOS DE AÇÃO, MAS ORDENADOS DOS MAIS VENDIDOS PARA OS MENOS

SELECT *
FROM jogo
WHERE ds_categoria = 'Ação'
ORDER BY qtd_copias_vendidas DESC;

--EXIBA TODOS OS JJOGOS DE TERROR EM ORDEM ALFABETICA


SELECT *
FROM jogo
WHERE ds_categoria = 'Terror'
ORDER BY nm_jogo ASC;