# Caminho de um arquivo de dados brutos do pacote

Localiza um arquivo instalado no diretorio `inst/extdata/` do pacote
faturamentovarejo usando
[`system.file`](https://rdrr.io/r/base/system.file.html).

## Usage

``` r
caminho_dados_brutos(arquivo)
```

## Arguments

- arquivo:

  Nome do arquivo dentro de `inst/extdata/` (por exemplo,
  `"cadastro.csv"` ou `"faturamento_2023.csv"`).

## Value

Uma string com o caminho completo para o arquivo no sistema.

## Examples

``` r
caminho_dados_brutos("cadastro.csv")
#> [1] "/home/runner/work/_temp/Library/faturamentovarejo/extdata/cadastro.csv"
```
