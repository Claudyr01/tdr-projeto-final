# Construtor da classe S3 faturamento

Valida uma tabela arrumada de faturamento de lojas e atribui a classe S3
`"faturamento"` preservando a estrutura de `tbl_df`.

## Usage

``` r
new_faturamento(x)
```

## Arguments

- x:

  Um `data.frame` ou `tibble` contendo as colunas obrigatorias `codigo`,
  `ano`, `mes`, `faturamento`, `nome`, `formato`, `area_m2` e
  `medida_relativa`.

## Value

Um objeto da classe `c("faturamento", class(x))`.

## Examples

``` r
dados <- arrumar_dados(ler_dados_brutos())
obj <- new_faturamento(dados)
class(obj)
#> [1] "faturamento" "tbl_df"      "tbl"         "data.frame" 
```
