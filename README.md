
# Grupo 05 — Combustíveis, inflação e câmbio

**UniEVANGÉLICA — Engenharia de Software**  
Disciplina: Data Science | Projeto Final — 3ª VA | 2026

## 1. Integrantes

- Kauan Alexander
- Vinicius Fernandes
- Hamilton Naranjo
- Beatriz Nogueira

## 2. Contextualização

Este projeto analisa os preços dos combustíveis em Goiás, considerando a inflação nacional e as variações cambiais.

A pesquisa integra dados públicos da Agência Nacional do Petróleo, Gás Natural e Biocombustíveis (ANP) e do Banco Central do Brasil (BCB), utilizando técnicas de integração de dados, ETL, consultas SQL, análise exploratória e visualização de dados.

### Pergunta-guia

Descontada a inflação, a gasolina em Goiás ficou mais cara? O preço acompanha o dólar?

### Objetivo

Analisar o comportamento dos preços dos combustíveis, identificar padrões e relações entre indicadores econômicos e transformar os resultados em informações que auxiliem a tomada de decisão.

### Público-alvo

Gestores de frotas e responsáveis pelo planejamento de custos operacionais em Goiás.

## 3. Fontes de dados

| Fonte | Publicador | Período | Coleta | Formato |
|---|---|---|---|---|
| Preços de combustíveis | ANP | Jan, mar, mai e jul/2026 | 05/12/2026* | CSV |
| IPCA — SGS 433 | Banco Central do Brasil | Jan/2025 a out/2026 | 05/12/2026 | JSON/API |
| Dólar — SGS 1 | Banco Central do Brasil | Jan/2025 a out/2026 | 05/12/2026 | JSON/API |

### Links oficiais

- [ANP — Série histórica de preços de combustíveis](https://www.gov.br/anp/pt-br/centrais-de-conteudo/dados-abertos/serie-historica-de-precos-de-combustiveis)
- [Banco Central — IPCA, série 433](https://api.bcb.gov.br/dados/serie/bcdata.sgs.433/dados?formato=json&dataInicial=01/01/2025&dataFinal=31/10/2026)
- [Banco Central — Dólar, série 1](https://api.bcb.gov.br/dados/serie/bcdata.sgs.1/dados?formato=json&dataInicial=01/01/2025&dataFinal=31/10/2026)

*O arquivo de março corresponde à base original do trabalho anterior, cuja data de coleta não foi registrada. Os demais arquivos foram coletados em 05/12/2026.*

Os meses indisponíveis não foram preenchidos artificialmente. A análise considera exclusivamente os períodos observados.

## 4. Tecnologias utilizadas

- Python
- Pandas
- NumPy
- SQLite
- SQL
- Matplotlib
- Seaborn
- Jupyter Notebook
- Google Colab
- Git e GitHub

## 5. Pipeline de dados

O projeto foi desenvolvido em cinco etapas:

1. Extração das fontes públicas.
2. Limpeza, transformação e integração dos dados.
3. Armazenamento e validação no SQLite.
4. Análise exploratória e visualização.
5. Comunicação dos resultados e recomendações.

![Diagrama do pipeline](docs/diagrama_pipeline.png)

## 6. Estrutura do projeto

```text
projeto-grupo05/
├── README.md
├── requirements.txt
├── dados/
│   ├── brutos/
│   ├── tratados/
│   └── projeto.db
├── notebooks/
│   ├── 01_extracao_integracao.ipynb
│   ├── 02_etl_sql.ipynb
│   └── 03_eda_visualizacao.ipynb
├── sql/
│   └── consultas.sql
├── figuras/
└── docs/
    ├── dicionario_dados.md
    ├── diagrama_pipeline.png
    ├── resumo_executivo.pdf
    ├── pitch_slides (1).pdf
    ├── Roteiro_Pitch_Grupo05.pdf
    └── resultados.json
```

## 7. Etapas de desenvolvimento

### Notebook 01 — Extração e integração

- Leitura das três fontes de dados.
- Limpeza e padronização.
- Harmonização das chaves temporais.
- Operações LEFT JOIN, INNER JOIN, CONCAT e JOIN por índice.
- Validação de cardinalidade e correspondência.
- Exportação dos dados tratados.

### Notebook 02 — ETL e SQLite

- Carregamento de três tabelas no SQLite.
- Definição dos tipos de dados e índices.
- Consultas SQL com JOIN, HAVING, CASE WHEN, CTE e funções de janela.
- Consultas de qualidade dos dados.
- Criação da VIEW `vw_final`.
- Validação cruzada dos resultados com Pandas.

### Notebook 03 — EDA e visualização

- Cinco perguntas analíticas e hipóteses.
- Análises univariadas, bivariadas e temporais.
- Estatísticas descritivas e identificação de valores extremos.
- Visualizações e painel consolidado.
- Avaliação das hipóteses.
- Recomendações e limitações.

## 8. Qualidade dos dados

| Indicador | Resultado |
|---|---:|
| Observações integradas | 193.769 |
| Unidades federativas | 27 |
| Tipos de combustível | 3 |
| Períodos observados | 4 |
| Tabelas no SQLite | 3 |
| Valores ausentes na base integrada | 0 |
| Observações ANP sem correspondência | 0 |
| Registros multiplicados pela integração | 0 |
| Correspondência dos registros ANP | 100% |
| Consultas SQL analíticas | 10 |
| Arquivos PNG da etapa de EDA | 9 |

## 9. Resultados das hipóteses

| Hipótese | Resultado | Status |
|---|---|---|
| H1 — A gasolina em Goiás encareceu nominalmente | +4,02% | Confirmada descritivamente |
| H2 — O aumento real foi menor que o nominal | +0,90% real contra +4,02% nominal | Confirmada descritivamente |
| H3 — Dólar e gasolina variam na mesma direção | Correlação de -0,853 em três intervalos | Inconclusiva |
| H4 — Goiás apresenta gasolina mais barata que a amostra nacional | GO: R$ 6,55/L; Brasil: R$ 6,56/L | Confirmada descritivamente |
| H5 — O etanol apresenta maior dispersão relativa | CV de 9,62% contra 4,90% da gasolina comum | Confirmada descritivamente |

As confirmações são descritivas e não representam testes de significância estatística.

## 10. Painel final

![Painel final de análise](figuras/09_painel.png)

### Big Idea

Entre janeiro e julho de 2026, considerando os períodos observados, a gasolina comum em Goiás apresentou aumento nominal de 4,02% e aumento real de 0,90%.

O planejamento dos custos de abastecimento deve considerar os preços locais e a inflação, sem depender exclusivamente das variações cambiais.

## 11. Recomendações

1. Monitorar semanalmente os preços dos combustíveis nas localidades de operação da frota.
2. Revisar o orçamento de abastecimento considerando os preços nominais e a inflação.
3. Ampliar a cobertura temporal dos dados antes de desenvolver modelos de previsão baseados no câmbio.

## 12. Limitações

- A análise considera quatro meses não consecutivos de 2026.
- As médias não são ponderadas pelo volume comercializado.
- Os dados representam uma amostra de estabelecimentos.
- O IPCA utilizado é nacional.
- A pequena quantidade de períodos limita as conclusões sobre o câmbio.
- Correlação não implica causalidade.

## 13. Como executar localmente

Crie um ambiente virtual:

```bash
python -m venv .venv
```

Ative o ambiente no Linux ou macOS:

```bash
source .venv/bin/activate
```

No Windows:

```bash
.venv\Scripts\activate
```

Instale as dependências:

```bash
pip install -r requirements.txt
```

Inicie o Jupyter Notebook:

```bash
jupyter notebook
```

Execute os três notebooks na ordem:

1. `01_extracao_integracao.ipynb`
2. `02_etl_sql.ipynb`
3. `03_eda_visualizacao.ipynb`

O Notebook 02 recria o banco SQLite local.

## 14. Como executar no Google Colab

1. Baixe o projeto completo em formato ZIP.
2. Abra o Notebook 01 no Google Colab.
3. Execute todas as células.
4. Quando solicitado, envie o ZIP completo.
5. Repita o procedimento nos notebooks 02 e 03, na ordem indicada.

Os dados tratados, o banco SQLite e os gráficos são gerados durante a execução.

## 15. Documentação

- [Dicionário de dados](docs/dicionario_dados.md)
- [Diagrama do pipeline](docs/diagrama_pipeline.png)
- [Consultas SQL](sql/consultas.sql)
- [Resumo executivo](docs/resumo_executivo.pdf)
- [Slides da apresentação](docs/pitch_slides%20%281%29.pdf)

## 16. Apresentação — Pitch

Apresentação desenvolvida pelos quatro integrantes do Grupo 05, com duração planejada de seis minutos.

**Link do vídeo:** https://drive.google.com/drive/folders/1sYbtDH1Y_wkY2gqSqQdUo1rWluygvM9X?usp=sharing

- [Slides do pitch](docs/pitch_slides%20%281%29.pdf)
- [Roteiro da apresentação](docs/Roteiro_Pitch_Grupo05.pdf)

---

Projeto desenvolvido para a disciplina de Data Science do curso de Engenharia de Software da UniEVANGÉLICA — 2026.
