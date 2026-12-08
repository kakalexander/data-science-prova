# Dicionário — vw_final
Granularidade: uma observação de preço de um produto em um estabelecimento/data; macroeconomia mensal repetida por observação. Não somar os indicadores macro.

| Coluna | Tipo SQLite | Origem | Descrição |
|---|---|---|---|
| data | TEXT | ANP | Data da coleta ISO |
| mes | TEXT | ANP/BCB | Chave AAAA-MM |
| uf | TEXT | ANP | Sigla do estado |
| municipio | TEXT | ANP | Município |
| produto | TEXT | ANP | Combustível |
| preco | REAL | ANP | Venda nominal R$/L |
| ipca_pct | REAL | SGS 433 | Inflação nacional mensal % |
| fator_marco | REAL | SGS 433 | Índice março/índice do mês |
| dolar_brl | REAL | SGS 1 | Média diária do mês, R$/US$ |
| preco_real | REAL | Cálculo | Preço em reais de março/2026 |
