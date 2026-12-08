# Grupo 05 — Combustíveis, inflação e câmbio
Engenharia de Software • UniEVANGÉLICA • Data Science

**Integrantes:** Kauan Alexander, Vinicius Fernandes, Hamilton Naranjo, Beatriz Nogueira e Vitor Hugo.

**Pergunta-guia:** descontada a inflação, a gasolina em Goiás ficou mais cara? O preço acompanha o dólar?

## Fontes
| Fonte | URL | Coleta | Formato |
|---|---|---|---|
| ANP — gasolina e etanol (jan, mar, mai, jul/2026) | https://www.gov.br/anp/pt-br/centrais-de-conteudo/dados-abertos/serie-historica-de-precos-de-combustiveis | 05/12/2026 (março: arquivo original fornecido pelo grupo, data original não registrada) | CSV |
| BCB SGS 433 — IPCA nacional, jan/2025 a out/2026 | https://api.bcb.gov.br/dados/serie/bcdata.sgs.433/dados?formato=json&dataInicial=01/01/2025&dataFinal=31/10/2026 | 05/12/2026 | JSON |
| BCB SGS 1 — dólar comercial, jan/2025 a out/2026 | https://api.bcb.gov.br/dados/serie/bcdata.sgs.1/dados?formato=json&dataInicial=01/01/2025&dataFinal=31/10/2026 | 05/12/2026 | JSON |

Arquivos ANP adicionais obtidos no endereço https://www.gov.br/anp/pt-br/centrais-de-conteudo/dados-abertos/arquivos/shpc/dsan/2026/MM-dados-abertos-precos-gasolina-etanol.csv/@@download/file (MM = 01, 05, 07). Outros meses retornaram erro de download; não foram imputados. A base original de março está preservada.

## Como executar
1. `python -m venv .venv`
2. `source .venv/bin/activate` (Windows: `.venv\Scripts\activate`)
3. `pip install -r requirements.txt`
4. `jupyter notebook`
5. Execute os notebooks 01, 02 e 03 em ordem (Restart & Run All). O notebook 02 recria o banco local de saída.

## Execução no Google Colab
Abra o notebook 01 e execute todas as células. Quando solicitado, envie o ZIP completo (não apenas o notebook). A primeira célula extrai os dados em /content/projeto-grupo05. Para executar os notebooks 02 e 03 na mesma sessão, use uma célula inicial com `%cd /content/projeto-grupo05` antes da configuração original. Se o Colab iniciar uma sessão separada, faça upload e extração do ZIP nessa sessão também. Os arquivos tratados e o banco já vêm no pacote; para regenerá-los, execute 01, 02 e 03 nessa ordem.

O notebook 01 também gera os gráficos 10–12 e os CSVs de auditoria na pasta de dados tratados.

## Resultado
Entre janeiro e julho, gasolina em Goiás variou +4.0% nominalmente e +0.9% em reais de março; o orçamento deve acompanhar preços locais e inflação, sem presumir efeito do dólar.

## Pitch
Link do vídeo: **PENDENTE — inserir após gravação pelos cinco integrantes.**
Roteiro em docs/roteiro_pitch.md. Cada integrante deve realizar contribuição e commit próprios. Nada de commits simulados.
