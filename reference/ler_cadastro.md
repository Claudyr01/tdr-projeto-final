# Ler tabela de cadastro das lojas

Le o arquivo CSV delimitado por ponto e virgula contendo o cadastro das
unidades da rede de varejo, com separador decimal virgula e codificacao
`latin1`.

## Usage

``` r
ler_cadastro(arquivo = caminho_dados_brutos("cadastro.csv"))
```

## Arguments

- arquivo:

  Caminho para o arquivo de cadastro. Por padrao, utiliza
  `caminho_dados_brutos("cadastro.csv")`.

## Value

Uma [`tibble`](https://tibble.tidyverse.org/reference/tibble.html) com
as colunas `codigo`, `nome`, `formato` e `area_m2`.

## Examples

``` r
cad <- ler_cadastro()
cad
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
```
