# Arrumar e integrar os dados de faturamento e cadastro

Empilha os tres anos de faturamento, reorganiza os meses em formato
longo (uma linha por unidade, ano e mes), converte `mes` em fator
ordenado na ordem do calendario, realiza a juncao ao cadastro
verificando a cardinalidade muitos-para-um e calcula a medida relativa
(`faturamento / area_m2`).

## Usage

``` r
arrumar_dados(dados_brutos)
```

## Arguments

- dados_brutos:

  Lista retornada por
  [`ler_dados_brutos`](https://claudyr01.github.io/tdr-projeto-final/reference/ler_dados_brutos.md),
  contendo `cadastro`, `d2023`, `d2024` e `d2025`.

## Value

Uma [`tibble`](https://tibble.tidyverse.org/reference/tibble.html)
arrumada com uma linha por unidade, ano e mes, contendo `codigo`, `ano`,
`mes`, `faturamento`, `nome`, `formato`, `area_m2` e `medida_relativa`.

## Examples

``` r
brutos <- ler_dados_brutos()
dados <- arrumar_dados(brutos)
dados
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
