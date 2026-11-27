#' Grafico em R base para objetos da classe faturamento
#'
#' Produz um grafico de linhas em R base mostrando a evolucao mensal da media
#' da medida relativa (milhares de reais por metro quadrado) por categoria de
#' formato da loja.
#'
#' @param x Um objeto da classe \code{"faturamento"}.
#' @param main Titulo principal do grafico.
#' @param xlab Rotulo do eixo horizontal.
#' @param ylab Rotulo do eixo vertical.
#' @param ... Argumentos graficos adicionais repassados a
#'   \code{\link[graphics]{matplot}}.
#'
#' @return O proprio objeto \code{x}, de forma invisivel.
#' @importFrom rlang .data
#' @export
#'
#' @examples
#' fat <- faturamento()
#' plot(fat)
plot.faturamento <- function(
  x,
  main = "Medida relativa media por mes e formato",
  xlab = "Mes",
  ylab = "Faturamento por area (mil R$/m2)",
  ...
) {
  resumo <- x |>
    dplyr::group_by(.data$mes, .data$formato) |>
    dplyr::summarise(
      media_rel = mean(.data$medida_relativa, na.rm = TRUE),
      .groups = "drop"
    ) |>
    tidyr::pivot_wider(
      names_from = "formato",
      values_from = "media_rel"
    ) |>
    dplyr::arrange(.data$mes)

  categorias <- setdiff(names(resumo), "mes")
  matriz_valores <- as.matrix(resumo[, categorias, drop = FALSE])
  cores <- c("#1b9e77", "#d95f02", "#7570b3", "#e7298a")[seq_along(categorias)]
  tipos_linha <- seq_along(categorias)
  simbolos <- 15L + seq_along(categorias)

  graphics::matplot(
    x = seq_len(nrow(resumo)),
    y = matriz_valores,
    type = "b",
    lty = tipos_linha,
    lwd = 2,
    pch = simbolos,
    col = cores,
    xaxt = "n",
    main = main,
    xlab = xlab,
    ylab = ylab,
    ...
  )
  graphics::axis(1, at = seq_len(nrow(resumo)), labels = as.character(resumo$mes))
  graphics::grid(nx = NA, ny = NULL, col = "gray85", lty = "dotted")
  graphics::legend(
    "topleft",
    legend = categorias,
    col = cores,
    lty = tipos_linha,
    lwd = 2,
    pch = simbolos,
    bty = "n"
  )

  invisible(x)
}

#' Grafico ggplot2 para objetos da classe faturamento
#'
#' Constroi um objeto \code{ggplot} com a evolucao mensal da medida relativa
#' media (milhares de reais por metro quadrado) por categoria de formato e ano.
#' Requer o pacote sugerido \pkg{ggplot2}.
#'
#' @param object Um objeto da classe \code{"faturamento"}.
#' @param ... Argumentos adicionais (nao utilizados).
#'
#' @return Um objeto \code{ggplot} pronto para exibicao ou personalizacao.
#' @importFrom rlang .data
#' @exportS3Method ggplot2::autoplot
#'
#' @examples
#' if (requireNamespace("ggplot2", quietly = TRUE)) {
#'   fat <- faturamento()
#'   p <- ggplot2::autoplot(fat)
#'   print(p)
#' }
autoplot.faturamento <- function(object, ...) {
  if (!requireNamespace("ggplot2", quietly = TRUE)) {
    rlang::abort(
      "O pacote 'ggplot2' e necessario para usar autoplot.faturamento().",
      class = "faturamentovarejo_pacote_ausente"
    )
  }

  dados_graf <- object |>
    dplyr::group_by(.data$ano, .data$mes, .data$formato) |>
    dplyr::summarise(
      media_relativa = mean(.data$medida_relativa, na.rm = TRUE),
      .groups = "drop"
    ) |>
    dplyr::mutate(ano_fator = factor(.data$ano))

  ggplot2::ggplot(
    dados_graf,
    ggplot2::aes(
      x = .data$mes,
      y = .data$media_relativa,
      color = .data$formato,
      group = .data$formato
    )
  ) +
    ggplot2::geom_line(linewidth = 0.9) +
    ggplot2::geom_point(size = 2) +
    ggplot2::facet_wrap(~ ano_fator, ncol = 1) +
    ggplot2::labs(
      title = "Evolucao mensal da medida relativa por categoria",
      subtitle = "Faturamento mensal dividido pela area de vendas (mil R$/m2)",
      x = "Mes",
      y = "Medida relativa media (mil R$/m2)",
      color = "Formato"
    ) +
    ggplot2::theme_minimal()
}
