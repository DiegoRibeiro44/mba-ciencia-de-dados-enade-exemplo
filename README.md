# MBA Ciência de Dados — Exemplo com ENADE

Projeto exemplo em **R** de análise do ENADE 2017, para uso didático na disciplina de Linguagem R.

## Problema resolvido

Mostrar um fluxo completo de projeto final: importação, preparação, filtragem e análise descritiva dos microdados.

## Abordagem

- leitura dos microdados do ENADE a partir de `data/raw/`;
- recorte para o curso de Análise e Desenvolvimento de Sistemas;
- criação de variáveis categóricas derivadas;
- tabelas e estatísticas descritivas.

## Stack

- R (>= 4.0)
- R Markdown, rmdformats
- ggplot2, plotly, dplyr, Hmisc, DescTools, kableExtra, gridExtra

O `packages.R` instala automaticamente o que faltar.

## Estrutura

```text
mba-ciencia-de-dados-enade-exemplo/
├── README.md
├── packages.R
├── data/
│   └── raw/
│       ├── README.md                     # instruções de download
│       └── microdados-enade-2017.txt     # não versionado (~246 MB)
├── outputs/
│   └── mba-ciencia-de-dados-enade-exemplo.html
└── src/
    ├── mba_ciencia_de_dados_enade_exemplo.Rmd
    ├── logo.png
    └── style.css
```

## Dados

Usa os **Microdados do ENADE 2017** (INEP). Baixe `microdados-enade-2017.txt` e coloque em
`data/raw/` — instruções e link em [`data/raw/README.md`](data/raw/README.md). O arquivo não é
versionado por ser grande (~246 MB); o `.Rmd` lê o caminho relativo `../data/raw/microdados-enade-2017.txt`.

## Como executar

A partir da **raiz do projeto**:

```r
source("packages.R")
rmarkdown::render("src/mba_ciencia_de_dados_enade_exemplo.Rmd",
                  output_file = "mba-ciencia-de-dados-enade-exemplo.html", output_dir = "outputs")
```

## Resultado esperado

- `outputs/mba-ciencia-de-dados-enade-exemplo.html` — relatório com as análises descritivas.
