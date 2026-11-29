# Package index

## Leitura de dados brutos

Funcoes para localizar e ler os arquivos CSV originais de cadastro e
faturamento.

- [`caminho_dados_brutos()`](https://claudyr01.github.io/tdr-projeto-final/reference/caminho_dados_brutos.md)
  : Caminho de um arquivo de dados brutos do pacote
- [`ler_cadastro()`](https://claudyr01.github.io/tdr-projeto-final/reference/ler_cadastro.md)
  : Ler tabela de cadastro das lojas
- [`ler_faturamento_anual()`](https://claudyr01.github.io/tdr-projeto-final/reference/ler_faturamento_anual.md)
  : Ler tabela anual de faturamento mensal das lojas
- [`ler_dados_brutos()`](https://claudyr01.github.io/tdr-projeto-final/reference/ler_dados_brutos.md)
  : Ler todos os arquivos de dados brutos do projeto

## Arrumacao e conferencia

Integracao das tabelas anuais ao cadastro e calculo da medida relativa.

- [`arrumar_dados()`](https://claudyr01.github.io/tdr-projeto-final/reference/arrumar_dados.md)
  : Arrumar e integrar os dados de faturamento e cadastro
- [`conferir_dados_brutos()`](https://claudyr01.github.io/tdr-projeto-final/reference/conferir_dados_brutos.md)
  : Conferir totais anuais e valores ausentes contra o LEIA-ME

## Classe S3 faturamento e resumos

Construtor e metodos de impressao e resumo estatistico.

- [`new_faturamento()`](https://claudyr01.github.io/tdr-projeto-final/reference/new_faturamento.md)
  : Construtor da classe S3 faturamento
- [`faturamento()`](https://claudyr01.github.io/tdr-projeto-final/reference/faturamento.md)
  : Ler, arrumar e construir objeto da classe faturamento
- [`print(`*`<faturamento>`*`)`](https://claudyr01.github.io/tdr-projeto-final/reference/print.faturamento.md)
  : Imprimir objeto da classe faturamento
- [`summary(`*`<faturamento>`*`)`](https://claudyr01.github.io/tdr-projeto-final/reference/summary.faturamento.md)
  : Resumir dados da classe faturamento
- [`print(`*`<summary.faturamento>`*`)`](https://claudyr01.github.io/tdr-projeto-final/reference/print.summary.faturamento.md)
  : Imprimir resumo da classe faturamento

## Visualizacao

Metodos graficos em R base e ggplot2.

- [`plot(`*`<faturamento>`*`)`](https://claudyr01.github.io/tdr-projeto-final/reference/plot.faturamento.md)
  : Grafico em R base para objetos da classe faturamento
- [`autoplot(`*`<faturamento>`*`)`](https://claudyr01.github.io/tdr-projeto-final/reference/autoplot.faturamento.md)
  : Grafico ggplot2 para objetos da classe faturamento
