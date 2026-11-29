# Resumir dados da classe faturamento

Calcula metricas descritivas do faturamento absoluto (em milhares de
reais) e da medida relativa (faturamento por metro quadrado) por
categoria de formato, por ano e por unidade.

## Usage

``` r
# S3 method for class 'faturamento'
summary(object, ...)
```

## Arguments

- object:

  Um objeto da classe `"faturamento"`.

- ...:

  Argumentos adicionais (nao utilizados).

## Value

Uma lista da classe `"summary.faturamento"` contendo tres tabelas:
`por_categoria`, `por_ano` e `por_unidade`.

## Examples

``` r
fat <- faturamento()
summary(fat)
#> Resumo do Faturamento da Rede de Varejo
#> =======================================
#> 
#> 1. Desempenho por categoria (formato):
#> # A tibble: 3 x 6
#>   formato  n_unidades meses_validos media_faturamento media_relativa
#>   <chr>         <int>         <int>             <dbl>          <dbl>
#> 1 Galeria           3           105              930.           1.16
#> 2 Rua               3           105              629.           1.20
#> 3 Shopping          4           140             1612.           1.58
#> # i 1 more variable: mediana_relativa <dbl>
#> 
#> 2. Evolucao anual:
#> # A tibble: 3 x 6
#>     ano meses_validos meses_ausentes faturamento_total media_relativa
#>   <int>         <int>          <int>             <dbl>          <dbl>
#> 1  2023           115              5           125505.           1.29
#> 2  2024           118              2           131571.           1.34
#> 3  2025           117              3           132252.           1.38
#> # i 1 more variable: mediana_relativa <dbl>
#> 
#> 3. Ranking por unidade (medida relativa: mil R$/m2):
#> # A tibble: 10 x 7
#>    codigo nome    formato area_m2 meses_validos faturamento_total media_relativa
#>    <chr>  <chr>   <chr>     <dbl>         <int>             <dbl>          <dbl>
#>  1 LJ11   "Loja ~ Shoppi~    1003            35            72663.          2.07 
#>  2 LJ08   "Loja ~ Shoppi~    1173            35            63821.          1.55 
#>  3 LJ05   "Loja ~ Rua         416            34            21788           1.54 
#>  4 LJ07   "Loja ~ Shoppi~     950            36            46684.          1.37 
#>  5 LJ02   "Loja ~ Shoppi~     946            34            42493.          1.32 
#>  6 LJ06   "Loja ~ Galeria    1032            36            46420.          1.25 
#>  7 LJ09   "Loja ~ Galeria     862            36            34999.          1.13 
#>  8 LJ03   "Loja ~ Rua         756            36            30228.          1.11 
#>  9 LJ04   "Loja ~ Galeria     449            33            16189.          1.09 
#> 10 LJ10   "Loja ~ Rua         424            35            14044.          0.946
```
