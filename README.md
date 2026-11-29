# faturamentovarejo

Pacote R desenvolvido para leitura, organizacao, validacao e analise descritiva de dados simulados do faturamento mensal (em milhares de reais) de lojas de uma rede de varejo entre 2023 e 2025, integrados ao cadastro das unidades.

## Instalacao

Instale a versao de desenvolvimento diretamente a partir do GitHub (incluindo a compilacao da vinheta):

```r
# install.packages("remotes")
remotes::install_github("Claudyr01/tdr-projeto-final", build_vignettes = TRUE)
```

## Exemplo de uso

```r
library(faturamentovarejo)

# Carrega e arruma os dados brutos na classe S3 "faturamento"
fat <- faturamento()
print(fat)

# Resumo estatistico por categoria (formato), ano e unidade
summary(fat)

# Visualizacao em R base
plot(fat)

# Visualizacao com ggplot2 (pacote sugerido)
if (requireNamespace("ggplot2", quietly = TRUE)) {
  ggplot2::autoplot(fat)
}

# Consulta da vinheta completa com a analise do projeto
vignette("faturamentovarejo", package = "faturamentovarejo")
```

## Estrutura do pacote

- `inst/extdata/`: arquivos originais de dados brutos (`cadastro.csv`, `faturamento_2023.csv`, `faturamento_2024.csv`, `faturamento_2025.csv` e `LEIA-ME.txt`).
- `R/leitura.R`: localizacao de arquivos (`caminho_dados_brutos()`) e leitura tipada com validacao (`ler_cadastro()`, `ler_faturamento_anual()`, `ler_dados_brutos()`).
- `R/arrumacao.R`: empilhamento anual, reorganizacao em formato longo, juncao ao cadastro, calculo da medida relativa (`faturamento / area_m2`) e conferencia com o `LEIA-ME.txt` (`arrumar_dados()`, `conferir_dados_brutos()`).
- `R/classe.R`: construtor da classe S3 `"faturamento"` (`new_faturamento()`, `faturamento()`) e metodos `print.faturamento()`, `summary.faturamento()` e `print.summary.faturamento()`.
- `R/visualizacao.R`: metodos graficos `plot.faturamento()` (R base) e `autoplot.faturamento()` (`ggplot2`).
- `tests/testthat/`: testes automatizados cobrindo leitura, arrumacao, validacoes de erro e metodos da classe S3.
- `vignettes/faturamentovarejo.Rmd`: relatorio completo da analise exploratoria do trienio 2023-2025.

## Observacao sobre o `R CMD check`

Em ambientes Linux/WSL sem acesso ao servidor externo de verificacao de relogio do R, o `R CMD check` pode exibir apenas uma nota informativa (`checking for future file timestamps ... NOTE: unable to verify current time`), sem nenhum erro (`0 errors`) ou aviso (`0 warnings`).
