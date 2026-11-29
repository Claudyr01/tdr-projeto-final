# Ler tabela anual de faturamento mensal das lojas

Le um arquivo CSV delimitado por ponto e virgula contendo o faturamento
mensal (em milhares de reais) das lojas em um determinado ano.

## Usage

``` r
ler_faturamento_anual(arquivo, ano)
```

## Arguments

- arquivo:

  Caminho para o arquivo CSV de faturamento anual.

- ano:

  Numero inteiro indicando o ano de referencia das medicoes.

## Value

Uma [`tibble`](https://tibble.tidyverse.org/reference/tibble.html) com
as colunas `codigo`, os doze meses (`jan` a `dez`) e `ano`.

## Examples

``` r
fat_2023 <- ler_faturamento_anual(caminho_dados_brutos("faturamento_2023.csv"), 2023L)
fat_2023
#> # A tibble: 10 x 14
#>    codigo   jan   fev   mar   abr   mai   jun   jul   ago   set   out   nov
#>    <chr>  <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl> <dbl>
#>  1 LJ02    867. 1018. 1052. 1074. 1239. 1100. 1100. 1113. 1154. 1384. 1206.
#>  2 LJ03    774.  745.  717.  866.  829.  804.  699.  770.  708.  735.  869 
#>  3 LJ04    406.   NA   406.  478   487.  473.  450.  483    NA   483.  517.
#>  4 LJ05    576.  475.  556.  480.  635.  627.  598   586.  632.  610.   NA 
#>  5 LJ06   1069.  996. 1158. 1260. 1185. 1290. 1181. 1225. 1122. 1168. 1581.
#>  6 LJ07    907.  983. 1025. 1068. 1346. 1119. 1288. 1265. 1054. 1287. 1428.
#>  7 LJ08   1526. 1352. 1478. 1386. 1828. 1712. 1871. 1676. 1738. 1885. 2021.
#>  8 LJ09    798.  710.  864.  886   966.  859.  971.  955.  938.  939. 1038.
#>  9 LJ10    302.  307.  349   337.  385.  377.  312.   NA   360.  396.  402.
#> 10 LJ11   1734. 1539. 2027. 1833. 1933. 1738. 2254. 2092. 1946. 2076. 2394.
#> # i 2 more variables: dez <dbl>, ano <int>
```
