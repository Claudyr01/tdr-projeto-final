#' Caminho de um arquivo de dados brutos do pacote
#'
#' Localiza um arquivo instalado no diretorio \code{inst/extdata/} do pacote
#' \pkg{faturamentovarejo} usando \code{\link[base]{system.file}}.
#'
#' @param arquivo Nome do arquivo dentro de \code{inst/extdata/} (por exemplo,
#'   \code{"cadastro.csv"} ou \code{"faturamento_2023.csv"}).
#'
#' @return Uma string com o caminho completo para o arquivo no sistema.
#' @export
#'
#' @examples
#' caminho_dados_brutos("cadastro.csv")
caminho_dados_brutos <- function(arquivo) {
  if (!is.character(arquivo) || length(arquivo) != 1L || is.na(arquivo) || !nzchar(arquivo)) {
    rlang::abort(
      "O argumento 'arquivo' deve ser uma string nao vazia.",
      class = "faturamentovarejo_argumento_invalido"
    )
  }

  caminho <- system.file("extdata", arquivo, package = "faturamentovarejo")
  if (!nzchar(caminho) || !file.exists(caminho)) {
    rlang::abort(
      paste0("Arquivo de dados brutos nao encontrado em inst/extdata: '", arquivo, "'."),
      class = "faturamentovarejo_arquivo_inexistente"
    )
  }

  caminho
}

validar_arquivo_existente <- function(arquivo) {
  if (!is.character(arquivo) || length(arquivo) != 1L || is.na(arquivo) || !nzchar(arquivo)) {
    rlang::abort(
      "O caminho do arquivo deve ser uma string nao vazia.",
      class = "faturamentovarejo_argumento_invalido"
    )
  }
  if (!file.exists(arquivo)) {
    rlang::abort(
      paste0("Arquivo nao encontrado: '", arquivo, "'."),
      class = "faturamentovarejo_arquivo_inexistente"
    )
  }
  invisible(TRUE)
}

validar_colunas_obrigatorias <- function(dados, colunas, contexto) {
  faltantes <- setdiff(colunas, names(dados))
  if (length(faltantes) > 0L) {
    rlang::abort(
      paste0(
        "Colunas obrigatorias ausentes em ", contexto, ": ",
        paste(faltantes, collapse = ", "), "."
      ),
      class = "faturamentovarejo_colunas_invalidas"
    )
  }
  invisible(TRUE)
}

#' Ler tabela de cadastro das lojas
#'
#' Le o arquivo CSV delimitado por ponto e virgula contendo o cadastro das
#' unidades da rede de varejo, com separador decimal virgula e codificacao
#' \code{latin1}.
#'
#' @param arquivo Caminho para o arquivo de cadastro. Por padrao, utiliza
#'   \code{caminho_dados_brutos("cadastro.csv")}.
#'
#' @return Uma \code{\link[tibble]{tibble}} com as colunas \code{codigo},
#'   \code{nome}, \code{formato} e \code{area_m2}.
#' @export
#'
#' @examples
#' cad <- ler_cadastro()
#' cad
ler_cadastro <- function(arquivo = caminho_dados_brutos("cadastro.csv")) {
  validar_arquivo_existente(arquivo)

  tipos_cadastro <- readr::cols(
    codigo = readr::col_character(),
    nome = readr::col_character(),
    formato = readr::col_character(),
    area_m2 = readr::col_double()
  )

  cadastro <- readr::read_csv2(
    file = arquivo,
    col_types = tipos_cadastro,
    locale = readr::locale(encoding = "latin1", decimal_mark = ",", grouping_mark = "."),
    na = c("", "NA", "-", " "),
    show_col_types = FALSE
  )

  validar_colunas_obrigatorias(
    cadastro,
    c("codigo", "nome", "formato", "area_m2"),
    "cadastro"
  )

  cadastro
}

#' Ler tabela anual de faturamento mensal das lojas
#'
#' Le um arquivo CSV delimitado por ponto e virgula contendo o faturamento
#' mensal (em milhares de reais) das lojas em um determinado ano.
#'
#' @param arquivo Caminho para o arquivo CSV de faturamento anual.
#' @param ano Numero inteiro indicando o ano de referencia das medicoes.
#'
#' @return Uma \code{\link[tibble]{tibble}} com as colunas \code{codigo},
#'   os doze meses (\code{jan} a \code{dez}) e \code{ano}.
#' @export
#'
#' @examples
#' fat_2023 <- ler_faturamento_anual(caminho_dados_brutos("faturamento_2023.csv"), 2023L)
#' fat_2023
ler_faturamento_anual <- function(arquivo, ano) {
  validar_arquivo_existente(arquivo)

  if (!is.numeric(ano) || length(ano) != 1L || is.na(ano) || ano != as.integer(ano)) {
    rlang::abort(
      "O argumento 'ano' deve ser um unico numero inteiro.",
      class = "faturamentovarejo_argumento_invalido"
    )
  }
  ano_int <- as.integer(ano)

  tipos_faturamento <- readr::cols(
    codigo = readr::col_character(),
    jan = readr::col_double(),
    fev = readr::col_double(),
    mar = readr::col_double(),
    abr = readr::col_double(),
    mai = readr::col_double(),
    jun = readr::col_double(),
    jul = readr::col_double(),
    ago = readr::col_double(),
    set = readr::col_double(),
    out = readr::col_double(),
    nov = readr::col_double(),
    dez = readr::col_double()
  )

  dados_ano <- readr::read_csv2(
    file = arquivo,
    col_types = tipos_faturamento,
    locale = readr::locale(encoding = "latin1", decimal_mark = ",", grouping_mark = "."),
    na = c("", "NA", "-", " "),
    show_col_types = FALSE
  )

  colunas_esperadas <- c(
    "codigo", "jan", "fev", "mar", "abr", "mai", "jun",
    "jul", "ago", "set", "out", "nov", "dez"
  )
  validar_colunas_obrigatorias(
    dados_ano,
    colunas_esperadas,
    paste0("faturamento_", ano_int)
  )

  dplyr::mutate(dados_ano, ano = ano_int)
}

#' Ler todos os arquivos de dados brutos do projeto
#'
#' Carrega a tabela de cadastro e as tres tabelas anuais de faturamento
#' (2023, 2024 e 2025) a partir dos caminhos informados.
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
#' @return Uma lista nomeada com quatro elementos (\code{cadastro}, \code{d2023},
#'   \code{d2024} e \code{d2025}).
#' @export
#'
#' @examples
#' brutos <- ler_dados_brutos()
#' names(brutos)
ler_dados_brutos <- function(
  arq_cadastro = caminho_dados_brutos("cadastro.csv"),
  arq_2023 = caminho_dados_brutos("faturamento_2023.csv"),
  arq_2024 = caminho_dados_brutos("faturamento_2024.csv"),
  arq_2025 = caminho_dados_brutos("faturamento_2025.csv")
) {
  list(
    cadastro = ler_cadastro(arq_cadastro),
    d2023 = ler_faturamento_anual(arq_2023, 2023L),
    d2024 = ler_faturamento_anual(arq_2024, 2024L),
    d2025 = ler_faturamento_anual(arq_2025, 2025L)
  )
}
