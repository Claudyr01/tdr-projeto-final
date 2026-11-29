# Ler, arrumar e construir objeto da classe faturamento

Funcao auxiliar que executa a leitura dos arquivos brutos, realiza a
arrumacao e devolve diretamente um objeto validado da classe
`"faturamento"`.

## Usage

``` r
faturamento(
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

Um objeto da classe `"faturamento"`.

## Examples

``` r
fat <- faturamento()
fat
#> <faturamento: 10 unidades | periodo 2023-2025 | 350 medicoes validas (10 ausentes)>
#> # A tibble: 360 x 8
#>    codigo   ano mes   faturamento nome           formato area_m2 medida_relativa
#>    <chr>  <int> <ord>       <dbl> <chr>          <chr>     <dbl>           <dbl>
#>  1 LJ02    2023 jan          867. "Loja Tel\u00~ Shoppi~     946           0.917
#>  2 LJ02    2023 fev         1018. "Loja Tel\u00~ Shoppi~     946           1.08 
#>  3 LJ02    2023 mar         1052. "Loja Tel\u00~ Shoppi~     946           1.11 
#>  4 LJ02    2023 abr         1074. "Loja Tel\u00~ Shoppi~     946           1.14 
#>  5 LJ02    2023 mai         1239. "Loja Tel\u00~ Shoppi~     946           1.31 
#>  6 LJ02    2023 jun         1100. "Loja Tel\u00~ Shoppi~     946           1.16 
#>  7 LJ02    2023 jul         1100. "Loja Tel\u00~ Shoppi~     946           1.16 
#>  8 LJ02    2023 ago         1113. "Loja Tel\u00~ Shoppi~     946           1.18 
#>  9 LJ02    2023 set         1154. "Loja Tel\u00~ Shoppi~     946           1.22 
#> 10 LJ02    2023 out         1384. "Loja Tel\u00~ Shoppi~     946           1.46 
#> # i 350 more rows
```
