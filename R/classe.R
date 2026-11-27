#' Construtor da classe S3 faturamento
#'
#' Valida uma tabela arrumada de faturamento de lojas e atribui a classe S3
#' \code{"faturamento"} preservando a estrutura de \code{tbl_df}.
#'
#' @param x Um \code{data.frame} ou \code{tibble} contendo as colunas
#'   obrigatorias \code{codigo}, \code{ano}, \code{mes}, \code{faturamento},
#'   \code{nome}, \code{formato}, \code{area_m2} e \code{medida_relativa}.
#'
#' @return Um objeto da classe \code{c("faturamento", class(x))}.
#' @export
#'
#' @examples
#' dados <- arrumar_dados(ler_dados_brutos())
#' obj <- new_faturamento(dados)
#' class(obj)
new_faturamento <- function(x) {
  if (!is.data.frame(x)) {
    rlang::abort(
      "O argumento 'x' deve ser um data.frame ou tibble.",
      class = "faturamentovarejo_classe_invalida"
    )
  }

  colunas_req <- c(
    "codigo", "ano", "mes", "faturamento",
    "nome", "formato", "area_m2", "medida_relativa"
  )
  validar_colunas_obrigatorias(x, colunas_req, "new_faturamento")

  if (!is.numeric(x$ano) || !is.numeric(x$faturamento) ||
      !is.numeric(x$area_m2) || !is.numeric(x$medida_relativa)) {
    rlang::abort(
      "As colunas 'ano', 'faturamento', 'area_m2' e 'medida_relativa' devem ser numericas.",
      class = "faturamentovarejo_tipos_invalidos"
    )
  }

  if (!inherits(x, "faturamento")) {
    class(x) <- c("faturamento", class(x))
  }

  x
}

#' Ler, arrumar e construir objeto da classe faturamento
#'
#' Funcao auxiliar que executa a leitura dos arquivos brutos, realiza a
#' arrumacao e devolve diretamente um objeto validado da classe
#' \code{"faturamento"}.
#'
#' @param arq_cadastro Caminho do arquivo de cadastro. Por padrao,
#'   \code{caminho_dados_brutos("cadastro.csv")}.
#' @param arq_2023 Caminho do arquivo de 2023. Por padrao,
#'   \code{caminho_dados_brutos("faturamento_2023.csv")}.
#' @param arq_2024 Caminho do arquivo de 2024. Por padrao,
#'   \code{caminho_dados_brutos("faturamento_2024.csv")}.
#' @param arq_2025 Caminho do arquivo de 2025. Por padrao,
#'   \code{caminho_dados_brutos("faturamento_2025.csv")}.
#'
#' @return Um objeto da classe \code{"faturamento"}.
#' @export
#'
#' @examples
#' fat <- faturamento()
#' fat
faturamento <- function(
  arq_cadastro = caminho_dados_brutos("cadastro.csv"),
  arq_2023 = caminho_dados_brutos("faturamento_2023.csv"),
  arq_2024 = caminho_dados_brutos("faturamento_2024.csv"),
  arq_2025 = caminho_dados_brutos("faturamento_2025.csv")
) {
  brutos <- ler_dados_brutos(
    arq_cadastro = arq_cadastro,
    arq_2023 = arq_2023,
    arq_2024 = arq_2024,
    arq_2025 = arq_2025
  )
  arrumados <- arrumar_dados(brutos)
  new_faturamento(arrumados)
}

#' Imprimir objeto da classe faturamento
#'
#' Exibe um cabecalho com o resumo estrutural dos dados (periodo, unidades e
#' observacoes validas) e delega a exibicao da tabela ao metodo seguinte.
#'
#' @param x Um objeto da classe \code{"faturamento"}.
#' @param ... Argumentos adicionais repassados ao metodo seguinte.
#'
#' @return O proprio objeto \code{x}, de forma invisivel.
#' @export
print.faturamento <- function(x, ...) {
  n_unidades <- length(unique(x$codigo))
  anos <- sort(unique(x$ano))
  periodo <- if (length(anos) > 0L) {
    paste0(min(anos), "-", max(anos))
  } else {
    "indefinido"
  }
  n_validos <- sum(!is.na(x$faturamento))
  n_ausentes <- sum(is.na(x$faturamento))

  cat(
    sprintf(
      "<faturamento: %d unidades | periodo %s | %d medicoes validas (%d ausentes)>\n",
      n_unidades, periodo, n_validos, n_ausentes
    )
  )
  NextMethod()
  invisible(x)
}

#' Resumir dados da classe faturamento
#'
#' Calcula metricas descritivas do faturamento absoluto (em milhares de reais)
#' e da medida relativa (faturamento por metro quadrado) por categoria de
#' formato, por ano e por unidade.
#'
#' @param object Um objeto da classe \code{"faturamento"}.
#' @param ... Argumentos adicionais (nao utilizados).
#'
#' @return Uma lista da classe \code{"summary.faturamento"} contendo tres
#'   tabelas: \code{por_categoria}, \code{por_ano} e \code{por_unidade}.
#' @importFrom rlang .data
#' @export
#'
#' @examples
#' fat <- faturamento()
#' summary(fat)
summary.faturamento <- function(object, ...) {
  por_categoria <- object |>
    dplyr::group_by(.data$formato) |>
    dplyr::summarise(
      n_unidades = dplyr::n_distinct(.data$codigo),
      meses_validos = sum(!is.na(.data$faturamento)),
      media_faturamento = mean(.data$faturamento, na.rm = TRUE),
      media_relativa = mean(.data$medida_relativa, na.rm = TRUE),
      mediana_relativa = stats::median(.data$medida_relativa, na.rm = TRUE),
      .groups = "drop"
    )

  por_ano <- object |>
    dplyr::group_by(.data$ano) |>
    dplyr::summarise(
      meses_validos = sum(!is.na(.data$faturamento)),
      meses_ausentes = sum(is.na(.data$faturamento)),
      faturamento_total = sum(.data$faturamento, na.rm = TRUE),
      media_relativa = mean(.data$medida_relativa, na.rm = TRUE),
      mediana_relativa = stats::median(.data$medida_relativa, na.rm = TRUE),
      .groups = "drop"
    )

  por_unidade <- object |>
    dplyr::group_by(.data$codigo, .data$nome, .data$formato, .data$area_m2) |>
    dplyr::summarise(
      meses_validos = sum(!is.na(.data$faturamento)),
      faturamento_total = sum(.data$faturamento, na.rm = TRUE),
      media_relativa = mean(.data$medida_relativa, na.rm = TRUE),
      .groups = "drop"
    ) |>
    dplyr::arrange(dplyr::desc(.data$media_relativa))

  res <- list(
    por_categoria = por_categoria,
    por_ano = por_ano,
    por_unidade = por_unidade
  )
  class(res) <- "summary.faturamento"
  res
}

#' Imprimir resumo da classe faturamento
#'
#' Exibe de forma estruturada as tabelas produzidas por
#' \code{\link{summary.faturamento}}.
#'
#' @param x Um objeto da classe \code{"summary.faturamento"}.
#' @param ... Argumentos adicionais repassados a \code{print}.
#'
#' @return O proprio objeto \code{x}, de forma invisivel.
#' @export
print.summary.faturamento <- function(x, ...) {
  cat("Resumo do Faturamento da Rede de Varejo\n")
  cat("=======================================\n\n")
  cat("1. Desempenho por categoria (formato):\n")
  print(x$por_categoria, ...)
  cat("\n2. Evolucao anual:\n")
  print(x$por_ano, ...)
  cat("\n3. Ranking por unidade (medida relativa: mil R$/m2):\n")
  print(x$por_unidade, ...)
  invisible(x)
}
