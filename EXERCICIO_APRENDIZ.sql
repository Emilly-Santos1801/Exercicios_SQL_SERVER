
USE TreinoSQL;
GO

INSERT INTO empresa VALUES
(1, 'Localiza'),
(2, 'Movida'),
(3, 'Unidas'),
(4, 'Foco');

INSERT INTO carro VALUES
(10, 'Fiat', 'Argo', 1),
(11, 'Chevrolet', 'Onix', 1),
(12, 'Volkswagen', 'Polo', 2),
(13, 'Fiat', 'Mobi', 3),
(14, 'Toyota', 'Corolla', 2),
(15, 'Hyundai', 'HB20', 4),
(16, 'Honda', 'Civic', 3);

INSERT INTO viagem VALUES
(1, 10, 15000, '2022-10-10'),
(2, 10, 20000, '2022-11-15'),
(3, 11, 10000, '2022-12-20'),
(4, 12, 30000, '2022-10-05'),
(5, 14, 25000, '2022-12-01'),
(6, 13, 12000, '2022-11-10'),
(7, 15, 8000, '2023-01-10'),
(8, 16, 40000, '2022-09-15');
GO

-- EXERCÍCIO 1
-- Apresentar o nome das empresas e a soma total
-- da distância percorrida pelos seus carros em viagens.
-- Mostrar somente empresas cuja soma seja superior a 30.000 km.
-- Ordenar pela distância em ordem decrescente.


-- ESCREVA SUA CONSULTA AQUI:
SELECT empresa.nome, SUM(viagem.distanciaPercorrida) AS soma
FROM empresa
INNER JOIN carro
ON carro.idEmpresa = empresa.id
INNER JOIN viagem
ON viagem.idCarro= carro.id
GROUP BY empresa.nome
HAVING SUM(viagem.distanciaPercorrida)> 30000
ORDER BY soma DESC


-- EXERCÍCIO 2
-- Apresentar marca e modelo dos carros que nunca realizaram viagens.


-- ESCREVA SUA CONSULTA AQUI:
SELECT carro.marca, carro.modelo
FROM carro
LEFT OUTER JOIN viagem
ON carro.id= viagem.idCarro
WHERE viagem.id IS NULL


-- EXERCÍCIO 3
-- Apresentar o nome das empresas que possuem mais de um carro cadastrado.


-- ESCREVA SUA CONSULTA AQUI:
SELECT empresa.nome 
FROM empresa
INNER JOIN carro
ON empresa.id = carro.idEmpresa
GROUP BY empresa.nome
HAVING (COUNT(carro.id)>1)


-- EXERCÍCIO 4
-- Apresentar marca, modelo e distância total percorrida por cada carro.
-- Mostrar apenas carros com distância total superior a 20.000 km.


-- ESCREVA SUA CONSULTA AQUI:
SELECT carro.marca, carro.modelo, SUM (viagem.distanciaPercorrida) AS distância_total
FROM carro
INNER JOIN viagem
ON carro.id = viagem.idCarro
GROUP BY carro.marca, carro.modelo
HAVING (SUM(viagem.distanciaPercorrida)> 20000)



-- EXERCÍCIO 5
-- Considerando que hoje é 01/01/2023,
-- apresentar as viagens realizadas nos últimos 3 meses.
-- Mostrar marca, modelo e data da viagem.
-- Ordenar pela data em ordem crescente.

SELECT carro.marca, carro.modelo, viagem.data
FROM carro
INNER JOIN viagem
ON carro.id = viagem.idCarro
WHERE viagem.data BETWEEN '01/10/2022' AND '01/01/2023'
GROUP BY carro.marca, carro.modelo, viagem.data
ORDER BY viagem.data ASC


-- EXERCÍCIO 6
-- Apresentar o nome das empresas e a quantidade de carros
-- cadastrados em cada uma.
-- Ordenar pelo nome da empresa em ordem crescente.


-- ESCREVA SUA CONSULTA AQUI:
select empresa.nome, COUNT (carro.id) as quant
from empresa
inner join carro 
on carro.idEmpresa = empresa.id
group by empresa.nome
order by empresa.nome asc



-- EXERCÍCIO 7
-- Apresentar a marca, o modelo e a quantidade de viagens
-- realizadas por cada carro.
-- Mostrar somente carros que realizaram mais de uma viagem.


-- ESCREVA SUA CONSULTA AQUI:
SELECT carro.marca, carro.modelo, COUNT (viagem.id) AS quant
FROM carro
INNER JOIN viagem
ON carro.id = viagem.idCarro
GROUP BY carro.marca, carro.modelo
HAVING (COUNT(viagem.id)>1)

-- EXERCÍCIO 8
-- Apresentar o nome das empresas e a distância média
-- percorrida pelos seus carros em viagens.
-- Mostrar somente empresas cuja média seja superior a 15.000 km.


-- ESCREVA SUA CONSULTA AQUI:
SELECT empresa.nome, AVG (viagem.distanciaPercorrida) AS media
FROM empresa
INNER JOIN carro
ON carro.idEmpresa = empresa.id
INNER JOIN viagem
ON viagem.idCarro = carro.id
GROUP BY empresa.nome
HAVING (AVG(viagem.distanciaPercorrida)>15000)

-- EXERCÍCIO 9
-- Apresentar a marca, o modelo e a maior distância percorrida
-- em uma única viagem por cada carro.
-- Ordenar pela maior distância em ordem decrescente.


-- ESCREVA SUA CONSULTA AQUI:
SELECT CARRO.marca, CARRO.modelo, MAX(viagem.distanciaPercorrida) AS maior_dist
FROM carro
INNER JOIN viagem
ON CARRO.id = viagem.idCarro
GROUP BY carro.marca, carro.modelo
ORDER BY maior_dist DESC


-- EXERCÍCIO 10
-- Apresentar o nome das empresas que possuem carros
-- cadastrados, mas que ainda não realizaram nenhuma viagem.


-- ESCREVA SUA CONSULTA AQUI:
SELECT empresa.nome
FROM empresa
INNER JOIN carro
ON CARRO.idEmpresa = empresa.id
LEFT OUTER JOIN viagem
ON VIAGEM.idCarro = carro.id
WHERE viagem.idCarro IS NULL



-- EXERCÍCIO 11
-- Apresentar a marca e o modelo dos carros cuja soma
-- das distâncias percorridas em viagens seja superior a 25.000 km.
-- Ordenar pela marca e modelo em ordem crescente.


-- ESCREVA SUA CONSULTA AQUI:
SELECT carro.marca, carro.modelo
FROM carro
INNER JOIN viagem
ON viagem.idCarro = carro.id
GROUP BY CARRO.marca, carro.modelo
HAVING (SUM(viagem.distanciaPercorrida)>25000) 
ORDER BY CARRO.marca, CARRO.modelo ASC


-- EXERCÍCIO 12
-- Apresentar o nome das empresas e a quantidade total
-- de viagens realizadas pelos seus carros.
-- Mostrar somente empresas que realizaram pelo menos 2 viagens.


-- ESCREVA SUA CONSULTA AQUI:
SELECT empresa.nome, COUNT (viagem.id) AS quant
FROM empresa
INNER JOIN carro
ON CARRO.idEmpresa = empresa.id
INNER JOIN viagem
ON viagem.idCarro = CARRO.id
GROUP BY empresa.nome
HAVING (COUNT (viagem.id)>=2)




-- EXERCÍCIO 13
-- Apresentar a marca, o modelo e a data das viagens
-- realizadas durante o mês de novembro de 2022.
-- Ordenar pela data em ordem decrescente.


-- ESCREVA SUA CONSULTA AQUI:
SELECT carro.marca, carro.modelo, viagem.data
FROM carro
INNER JOIN viagem
ON viagem.idCarro = carro.id
WHERE viagem.data BETWEEN '01/11/2022' AND '30/11/2022'
GROUP BY carro.marca, carro.modelo, viagem.data
ORDER BY viagem.data DESC


-- EXERCÍCIO 14
-- Apresentar o nome das empresas e a menor distância
-- percorrida em uma viagem por seus carros.
-- Ordenar pela menor distância em ordem crescente.


-- ESCREVA SUA CONSULTA AQUI:
SELECT empresa.nome, MIN(viagem.distanciaPercorrida) AS menor_dist
FROM empresa
INNER JOIN carro
ON carro.idEmpresa = empresa.id
INNER JOIN viagem
ON viagem.idCarro = carro.id
GROUP BY empresa.nome
ORDER BY menor_dist ASC



-- EXERCÍCIO 15
-- Apresentar o nome das empresas e a soma total das distâncias
-- percorridas por seus carros.
-- Mostrar somente empresas cuja soma seja superior a 30.000 km.
-- Ordenar pelo nome da empresa em ordem alfabética.
SELECT empresa.nome, SUM (viagem.distanciaPercorrida) AS soma_total
FROM empresa
INNER JOIN carro
ON carro.idEmpresa = empresa.id
INNER JOIN viagem
ON viagem.idCarro = carro.id
GROUP BY empresa.nome
HAVING (SUM(viagem.distanciaPercorrida)>30000)
ORDER BY empresa.nome ASC


-- EXERCÍCIO 16
-- Apresentar as marcas diferentes dos carros cadastrados.
-- Não repetir marcas.


-- ESCREVA SUA CONSULTA AQUI:
 SELECT  DISTINCT carro.marca
 FROM carro



-- EXERCÍCIO 17
-- Apresentar marca, modelo e distância percorrida
-- dos carros que tiveram viagens com distância
-- entre 10.000 e 25.000 km.
-- Ordenar pela distância em ordem decrescente.


-- ESCREVA SUA CONSULTA AQUI:
SELECT carro.marca, carro.modelo,viagem.distanciaPercorrida
FROM carro
INNER JOIN viagem
ON carro.id = viagem.idCarro
WHERE viagem.distanciaPercorrida
BETWEEN 10000 AND 25000
ORDER BY viagem.distanciaPercorrida DESC


-- EXERCÍCIO 18
-- Apresentar o nome das empresas que possuem carros
-- das marcas Fiat ou Toyota.


-- ESCREVA SUA CONSULTA AQUI:
SELECT empresa.nome
FROM empresa
INNER JOIN carro
ON carro.idEmpresa= empresa.id
WHERE carro.marca IN ('Fiat', 'Toyota')



-- EXERCÍCIO 19
-- Apresentar marca e modelo dos carros que não possuem
-- viagens cadastradas.


-- ESCREVA SUA CONSULTA AQUI:
SELECT carro.marca, carro.modelo
FROM carro
LEFT OUTER JOIN viagem
ON carro.id = viagem.idCarro
WHERE viagem.id IS NULL


-- EXERCÍCIO 20
-- Alterar a distância percorrida da viagem de ID 7
-- para 12.000 km.


-- ESCREVA SUA CONSULTA AQUI:
UPDATE viagem
SET distanciaPercorrida = 12000
WHERE id = 7



-- EXERCÍCIO 21
-- Excluir a viagem de ID 8.


-- ESCREVA SUA CONSULTA AQUI:
DELETE FROM viagem
WHERE id = 8


-- EXERCÍCIO 22
-- Apresentar o nome das empresas e a quantidade de viagens
-- realizadas por seus carros.
-- Mostrar apenas empresas que realizaram exatamente
-- uma viagem.


-- ESCREVA SUA CONSULTA AQUI:
SELECT empresa.nome, COUNT(viagem.id) AS quant
FROM empresa
INNER JOIN carro
ON carro.idEmpresa = empresa.id
INNER JOIN  viagem
ON viagem.idCarro = carro.id
GROUP BY empresa.nome
HAVING  COUNT(viagem.id)=1


-- EXERCÍCIO 23
-- Apresentar marca, modelo e data das viagens realizadas
-- entre setembro e dezembro de 2022.
-- Ordenar pela data em ordem crescente.


-- ESCREVA SUA CONSULTA AQUI:
SELECT carro.marca, carro.modelo, viagem.data
FROM carro
INNER JOIN viagem
ON carro.id = viagem.idCarro
WHERE viagem.data BETWEEN '01/09/2022' AND '31/12/2022'
ORDER BY viagem.data ASC

-- EXERCÍCIO 24
-- Aumentar em 5.000 km a distância percorrida
-- em todas as viagens realizadas pelo carro de ID 10.


-- ESCREVA SUA CONSULTA AQUI:
UPDATE viagem
SET distanciaPercorrida =distanciaPercorrida+ 5000
WHERE idCarro = 10


-- EXERCÍCIO 25
-- Excluir todos os carros da marca Fiat que pertencem
-- à empresa de ID 3.


-- ESCREVA SUA CONSULTA AQUI:
DELETE carro
FROM carro
INNER JOIN empresa
ON carro.idEmpresa= empresa.id
WHERE empresa.id = 3
AND carro.marca = 'Fiat'

-- EXERCÍCIO 26
-- Apresentar a marca, o modelo e a distância percorrida
-- em cada viagem.
-- Classificar a distância utilizando CASE:
-- Até 10.000 km: 'Curta'
-- De 10.001 até 20.000 km: 'Média'
-- De 20.001 até 30.000 km: 'Longa'
-- Acima de 30.000 km: 'Muito longa'.


-- ESCREVA SUA CONSULTA AQUI:
SELECT carro.marca, carro.modelo, viagem.distanciaPercorrida,
CASE 
	WHEN viagem.distanciaPercorrida<=10000 THEN 'Curta'
	WHEN viagem.distanciaPercorrida BETWEEN 10001 AND 20000 THEN  'Média'
	WHEN viagem.distanciaPercorrida BETWEEN 20001 AND 30000 THEN  'Longa'
	ELSE 'Muito Longa'
END AS classificação
FROM carro
INNER JOIN viagem
ON viagem.idCarro = carro.id

-- EXERCÍCIO 27
-- Apresentar o nome das empresas e a quantidade de viagens
-- realizadas pelos seus carros.
-- Classificar utilizando CASE:
-- Mais de 2 viagens: 'Alta utilização'
-- Exatamente 2 viagens: 'Média utilização'
-- Apenas 1 viagem: 'Baixa utilização'.


-- ESCREVA SUA CONSULTA AQUI:
SELECT empresa.nome, COUNT (viagem.distanciaPercorrida) AS quant,
CASE 
	WHEN COUNT(viagem.distanciaPercorrida)=2 THEN 'Média Utilização'
	WHEN COUNT(viagem.distanciaPercorrida) > 2 THEN 'Alta Utilização'
ELSE 'Baixa Utilização'
END AS Classificação
FROM empresa
INNER JOIN carro
ON carro.idEmpresa = empresa.id
INNER JOIN viagem
ON viagem.idCarro = carro.id
GROUP BY empresa.nome

-- EXERCÍCIO 28
-- Apresentar o nome das empresas retirando os espaços
-- em branco existentes no final do nome.
-- Utilizar RTRIM.


-- ESCREVA SUA CONSULTA AQUI:
SELECT RTRIM(empresa.nome) AS Nome
FROM empresa


-- EXERCÍCIO 29
-- Apresentar o nome das empresas sem espaços no final
-- e uma classificação utilizando CASE:
-- Se o nome for Localiza: 'Grande empresa'
-- Se o nome for Movida: 'Grande empresa'
-- Para as demais: 'Outra empresa'.


-- ESCREVA SUA CONSULTA AQUI:
SELECT RTRIM(empresa.nome) AS Nome,
CASE 
	WHEN empresa.nome = 'Localiza' THEN 'Grande Empresa'
	WHEN empresa.nome= 'Movida' THEN 'Grande Empresa'
	ELSE 'Outra Empresa'
END 'Classificação'
FROM empresa

-- EXERCÍCIO 30
-- Apresentar o nome das empresas e a soma total das
-- distâncias percorridas por seus carros em viagens.
-- Classificar utilizando CASE:
-- Soma superior a 50.000 km: 'Excelente'
-- Soma entre 20.001 e 50.000 km: 'Regular'
-- Soma até 20.000 km: 'Baixa'.


-- ESCREVA SUA CONSULTA AQUI:
SELECT empresa.nome, SUM(viagem.distanciaPercorrida) AS soma,
CASE 
	WHEN SUM(viagem.distanciaPercorrida) BETWEEN 20001 AND 50000 THEN 'Regular'
	WHEN SUM(viagem.distanciaPercorrida) <= 20000 THEN 'Baixa'
	ELSE 'Excelente'
END Classificação
FROM empresa
INNER JOIN carro
ON carro.idEmpresa = empresa.id
INNER JOIN viagem
ON viagem.idCarro = carro.id
GROUP BY empresa.nome


-- EXERCÍCIO 31
-- Apresentar a marca, o modelo, o nome da empresa
-- e a quantidade de viagens realizadas por cada carro.
-- Classificar utilizando CASE:
-- Mais de uma viagem: 'Recorrente'
-- Uma viagem: 'Pouco utilizado'
-- Nenhuma viagem: 'Sem utilização'.
-- Ordenar pela quantidade de viagens em ordem decrescente.


-- ESCREVA SUA CONSULTA AQUI:
SELECT carro.marca, carro.modelo, empresa.nome, COUNT(viagem.distanciaPercorrida) AS quant,
CASE 
	WHEN COUNT(viagem.distanciaPercorrida)=1 THEN 'Pouco Utilizado'
	WHEN COUNT (viagem.distanciaPercorrida)=0 THEN 'Sem utilização'
	ELSE 'Recorrente'
END Classificação
FROM empresa
INNER JOIN carro
ON carro.idEmpresa = empresa.id
LEFT OUTER JOIN viagem
ON carro.id = viagem.idCarro
GROUP BY carro.marca, carro.modelo, empresa.nome
ORDER BY quant DESC