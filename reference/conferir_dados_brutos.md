# Conferir totais anuais e valores ausentes contra o LEIA-ME

Calcula por ano o numero de observacoes, a quantidade de meses sem
registro e a soma do faturamento registrado, permitindo conferir a
integridade da leitura e da arrumacao.

## Usage

``` r
conferir_dados_brutos(tabela_arrumada)
```

## Arguments

- tabela_arrumada:

  Tibble retornada por
  [`arrumar_dados`](https://claudyr01.github.io/tdr-projeto-final/reference/arrumar_dados.md).

## Value

Uma [`tibble`](https://tibble.tidyverse.org/reference/tibble.html) com
as colunas `ano`, `n_linhas`, `meses_ausentes` e `soma_valores`.

## Examples

``` r
dados <- arrumar_dados(ler_dados_brutos())
conferir_dados_brutos(dados)
#> # A tibble: 3 x 4
#>     ano n_linhas meses_ausentes soma_valores
#>   <int>    <int>          <int>        <dbl>
#> 1  2023      120              5      125505.
#> 2  2024      120              2      131571.
#> 3  2025      120              3      132252.
```
