# Grafico ggplot2 para objetos da classe faturamento

Constroi um objeto `ggplot` com a evolucao mensal da medida relativa
media (milhares de reais por metro quadrado) por categoria de formato e
ano. Requer o pacote sugerido ggplot2.

## Usage

``` r
# S3 method for class 'faturamento'
autoplot(object, ...)
```

## Arguments

- object:

  Um objeto da classe `"faturamento"`.

- ...:

  Argumentos adicionais (nao utilizados).

## Value

Um objeto `ggplot` pronto para exibicao ou personalizacao.

## Examples

``` r
if (requireNamespace("ggplot2", quietly = TRUE)) {
  fat <- faturamento()
  p <- ggplot2::autoplot(fat)
  print(p)
}
```
