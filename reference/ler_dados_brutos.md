# Ler todos os arquivos de dados brutos do projeto

Carrega a tabela de cadastro e as tres tabelas anuais de faturamento
(2023, 2024 e 2025) a partir dos caminhos informados.

## Usage

``` r
ler_dados_brutos(
  arq_cadastro = caminho_dados_brutos("cadastro.csv"),
  arq_2023 = caminho_dados_brutos("faturamento_2023.csv"),
  arq_2024 = caminho_dados_brutos("faturamento_2024.csv"),
  arq_2025 = caminho_dados_brutos("faturamento_2025.csv")
)
```

## Arguments

- arq_cadastro:

  Caminho do arquivo de cadastro. Por padrao,
  `caminho_dados_brutos("cadastro.csv")`.

- arq_2023:

  Caminho do arquivo de 2023. Por padrao,
  `caminho_dados_brutos("faturamento_2023.csv")`.

- arq_2024:

  Caminho do arquivo de 2024. Por padrao,
  `caminho_dados_brutos("faturamento_2024.csv")`.

- arq_2025:

  Caminho do arquivo de 2025. Por padrao,
  `caminho_dados_brutos("faturamento_2025.csv")`.

## Value

Uma lista nomeada com quatro elementos (`cadastro`, `d2023`, `d2024` e
`d2025`).

## Examples

``` r
brutos <- ler_dados_brutos()
names(brutos)
#> [1] "cadastro" "d2023"    "d2024"    "d2025"   
```
