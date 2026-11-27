#' Arrumar e integrar os dados de faturamento e cadastro
#'
#' Empilha os tres anos de faturamento, reorganiza os meses em formato longo
#' (uma linha por unidade, ano e mes), converte \code{mes} em fator ordenado na
#' ordem do calendario, realiza a juncao ao cadastro verificando a
#' cardinalidade muitos-para-um e calcula a medida relativa
#' (\code{faturamento / area_m2}).
#'
#' @param dados_brutos Lista retornada por \code{\link{ler_dados_brutos}},
#'   contendo \code{cadastro}, \code{d2023}, \code{d2024} e \code{d2025}.
#'
#' @return Uma \code{\link[tibble]{tibble}} arrumada com uma linha por unidade,
#'   ano e mes, contendo \code{codigo}, \code{ano}, \code{mes},
#'   \code{faturamento}, \code{nome}, \code{formato}, \code{area_m2} e
#'   \code{medida_relativa}.
#' @importFrom rlang .data
#' @export
#'
#' @examples
#' brutos <- ler_dados_brutos()
#' dados <- arrumar_dados(brutos)
#' dados
arrumar_dados <- function(dados_brutos) {
  if (!is.list(dados_brutos) ||
      !all(c("cadastro", "d2023", "d2024", "d2025") %in% names(dados_brutos))) {
    rlang::abort(
      "O argumento 'dados_brutos' deve ser uma lista com 'cadastro', 'd2023', 'd2024' e 'd2025'.",
      class = "faturamentovarejo_argumento_invalido"
    )
  }

  meses_ref <- c(
    "jan", "fev", "mar", "abr", "mai", "jun",
    "jul", "ago", "set", "out", "nov", "dez"
  )

  validar_colunas_obrigatorias(
    dados_brutos$cadastro,
    c("codigo", "nome", "formato", "area_m2"),
    "cadastro"
  )

  for (nome_tab in c("d2023", "d2024", "d2025")) {
    validar_colunas_obrigatorias(
      dados_brutos[[nome_tab]],
      c("codigo", "ano", meses_ref),
      nome_tab
    )
  }

  if (anyDuplicated(dados_brutos$cadastro$codigo) > 0L) {
    rlang::abort(
      "A tabela de cadastro possui codigos de unidade duplicados.",
      class = "faturamentovarejo_cadastro_duplicado"
    )
  }

  dados_empilhados <- dplyr::bind_rows(
    dados_brutos$d2023,
    dados_brutos$d2024,
    dados_brutos$d2025
  )

  tabela_longa <- dados_empilhados |>
    tidyr::pivot_longer(
      cols = dplyr::all_of(meses_ref),
      names_to = "mes",
      values_to = "faturamento"
    ) |>
    dplyr::mutate(
      mes = factor(.data$mes, levels = meses_ref, ordered = TRUE)
    )

  tabela_arrumada <- tabela_longa |>
    dplyr::left_join(
      dados_brutos$cadastro,
      by = "codigo",
      relationship = "many-to-one"
    ) |>
    dplyr::mutate(
      medida_relativa = .data$faturamento / .data$area_m2
    )

  tabela_arrumada
}

#' Conferir totais anuais e valores ausentes contra o LEIA-ME
#'
#' Calcula por ano o numero de observacoes, a quantidade de meses sem registro
#' e a soma do faturamento registrado, permitindo conferir a integridade da
#' leitura e da arrumacao.
#'
#' @param tabela_arrumada Tibble retornada por \code{\link{arrumar_dados}}.
#'
#' @return Uma \code{\link[tibble]{tibble}} com as colunas \code{ano},
#'   \code{n_linhas}, \code{meses_ausentes} e \code{soma_valores}.
#' @importFrom rlang .data
#' @export
#'
#' @examples
#' dados <- arrumar_dados(ler_dados_brutos())
#' conferir_dados_brutos(dados)
conferir_dados_brutos <- function(tabela_arrumada) {
  validar_colunas_obrigatorias(
    tabela_arrumada,
    c("ano", "faturamento"),
    "tabela_arrumada"
  )

  tabela_arrumada |>
    dplyr::group_by(.data$ano) |>
    dplyr::summarise(
      n_linhas = dplyr::n(),
      meses_ausentes = sum(is.na(.data$faturamento)),
      soma_valores = sum(.data$faturamento, na.rm = TRUE),
      .groups = "drop"
    )
}
