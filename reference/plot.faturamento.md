# Grafico em R base para objetos da classe faturamento

Produz um grafico de linhas em R base mostrando a evolucao mensal da
media da medida relativa (milhares de reais por metro quadrado) por
categoria de formato da loja.

## Usage

``` r
# S3 method for class 'faturamento'
plot(
  x,
  main = "Medida relativa media por mes e formato",
  xlab = "Mes",
  ylab = "Faturamento por area (mil R$/m2)",
  ...
)
```

## Arguments

- x:

  Um objeto da classe `"faturamento"`.

- main:

  Titulo principal do grafico.

- xlab:

  Rotulo do eixo horizontal.

- ylab:

  Rotulo do eixo vertical.

- ...:

  Argumentos graficos adicionais repassados a
  [`matplot`](https://rdrr.io/r/graphics/matplot.html).

## Value

O proprio objeto `x`, de forma invisivel.

## Examples

``` r
fat <- faturamento()
plot(fat)
```
