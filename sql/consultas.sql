-- Visão final para análise
DROP VIEW IF EXISTS vw_final;
CREATE VIEW vw_final AS SELECT p.*,i.ipca_pct,i.fator_marco,d.dolar_brl,p.preco*i.fator_marco preco_real FROM precos p JOIN ipca i USING(mes) JOIN dolar d USING(mes);

-- Integração de três tabelas
SELECT p.mes,p.uf,p.produto,AVG(p.preco) preco_medio,AVG(i.ipca_pct) ipca_pct,AVG(d.dolar_brl) dolar_brl FROM precos p JOIN ipca i USING(mes) JOIN dolar d USING(mes) GROUP BY p.mes,p.uf,p.produto;

-- Grupos com pelo menos 100 observações
SELECT uf,produto,COUNT(*) n,AVG(preco) media FROM precos GROUP BY uf,produto HAVING COUNT(*)>=100;

-- Categoria de preço em relação a R$ 6
SELECT produto,CASE WHEN preco>=6 THEN 'A partir de 6' ELSE 'Abaixo de 6' END faixa,COUNT(*) n FROM precos GROUP BY produto,faixa;

-- CTE: média mensal de gasolina em Goiás
WITH mensal AS (SELECT mes,AVG(preco) media FROM precos WHERE uf='GO' AND produto='GASOLINA' GROUP BY mes) SELECT * FROM mensal ORDER BY mes;

-- Função de janela: variação entre períodos observados
WITH m AS (SELECT mes,AVG(preco) media FROM precos WHERE uf='GO' AND produto='GASOLINA' GROUP BY mes) SELECT *,media-LAG(media) OVER(ORDER BY mes) variacao FROM m;

-- Função de data
SELECT strftime('%Y-%m',data) mes,COUNT(*) n FROM precos GROUP BY 1;

-- Qualidade: nulos e chaves sem correspondência
SELECT COUNT(*) n,SUM(CASE WHEN p.preco IS NULL THEN 1 ELSE 0 END) nulos,SUM(CASE WHEN i.mes IS NULL OR d.mes IS NULL THEN 1 ELSE 0 END) sem_par FROM precos p LEFT JOIN ipca i USING(mes) LEFT JOIN dolar d USING(mes);

-- Qualidade: duplicidade da chave macro
SELECT mes,COUNT(*) n FROM ipca GROUP BY mes HAVING COUNT(*)>1;

-- Ranking por UF
SELECT uf,AVG(preco) media,RANK() OVER(ORDER BY AVG(preco) DESC) posicao FROM precos WHERE produto='GASOLINA' GROUP BY uf;

-- Consulta da visão final
SELECT mes,uf,produto,AVG(preco_real) media_real FROM vw_final GROUP BY mes,uf,produto;