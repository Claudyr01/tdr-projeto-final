# Analise do Faturamento das Lojas da Rede de Varejo (2023-2025)

## Introducao

O pacote **faturamentovarejo** organiza, valida e resume os dados
simulados do faturamento mensal (em milhares de reais) das unidades de
uma rede de varejo entre os anos de 2023 e 2025, associados ao cadastro
das lojas. Para comparar unidades com areas de vendas distintas
(`area_m2`), adota-se a **medida relativa** (`faturamento / area_m2`, em
milhares de reais por metro quadrado).

``` r

library(faturamentovarejo)
```

## Leitura, arrumacao e conferencia dos dados

``` r

brutos <- ler_dados_brutos()
brutos$cadastro
#> # A tibble: 11 x 4
#>    codigo nome                       formato  area_m2
#>    <chr>  <chr>                      <chr>      <dbl>
#>  1 LJ01   "Loja Foz do Igua\u00e7u"  Rua          966
#>  2 LJ02   "Loja Tel\u00eamaco Borba" Shopping     946
#>  3 LJ03   "Loja Toledo"              Rua          756
#>  4 LJ04   "Loja Antonina"            Galeria      449
#>  5 LJ05   "Loja Paranagu\u00e1"      Rua          416
#>  6 LJ06   "Loja Castro"              Galeria     1032
#>  7 LJ07   "Loja Cianorte"            Shopping     950
#>  8 LJ08   "Loja Arapongas"           Shopping    1173
#>  9 LJ09   "Loja Londrina"            Galeria      862
#> 10 LJ10   "Loja Medianeira"          Rua          424
#> 11 LJ11   "Loja Ivaipor\u00e3"       Shopping    1003
dados_arrumados <- arrumar_dados(brutos)
conferencia <- conferir_dados_brutos(dados_arrumados)
knitr::kable(conferencia, col.names = c("Ano", "Observacoes", "Meses ausentes", "Soma (mil R$)"), digits = 1)
```

|  Ano | Observacoes | Meses ausentes | Soma (mil R\$) |
|-----:|------------:|---------------:|---------------:|
| 2023 |         120 |              5 |       125504.9 |
| 2024 |         120 |              2 |       131570.9 |
| 2025 |         120 |              3 |       132252.5 |

## Classe S3 `faturamento` e resumos estatisticos

``` r

fat <- faturamento()
print(fat)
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
resumo <- summary(fat)
print(resumo)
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

## Visualizacoes

``` r

plot(fat)
```

![](faturamentovarejo_files/figure-html/grafico-base-1.png)

``` r

if (requireNamespace("ggplot2", quietly = TRUE)) {
  ggplot2::autoplot(fat)
}
```

![](faturamentovarejo_files/figure-html/grafico-ggplot2-1.png)
