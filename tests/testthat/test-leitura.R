test_that("caminho_dados_brutos localiza arquivos existentes e rejeita invalidos", {
  arq_cad <- caminho_dados_brutos("cadastro.csv")
  expect_true(file.exists(arq_cad))
  expect_match(arq_cad, "cadastro\\.csv$")

  expect_error(
    caminho_dados_brutos("inexistente.csv"),
    class = "faturamentovarejo_arquivo_inexistente"
  )
  expect_error(
    caminho_dados_brutos(""),
    class = "faturamentovarejo_argumento_invalido"
  )
  expect_error(
    caminho_dados_brutos(c("a.csv", "b.csv")),
    class = "faturamentovarejo_argumento_invalido"
  )
})

test_that("ler_cadastro le corretamente as 11 unidades e os tipos das colunas", {
  cad <- ler_cadastro()

  expect_s3_class(cad, "tbl_df")
  expect_equal(nrow(cad), 11L)
  expect_named(cad, c("codigo", "nome", "formato", "area_m2"))
  expect_type(cad$codigo, "character")
  expect_type(cad$nome, "character")
  expect_type(cad$formato, "character")
  expect_type(cad$area_m2, "double")
  expect_true("LJ01" %in% cad$codigo)
  expect_setequal(unique(cad$formato), c("Shopping", "Rua", "Galeria"))
})

test_that("ler_faturamento_anual valida argumentos e converte ausencias corretamente", {
  arq_2023 <- caminho_dados_brutos("faturamento_2023.csv")
  d2023 <- ler_faturamento_anual(arq_2023, 2023L)

  expect_s3_class(d2023, "tbl_df")
  expect_equal(nrow(d2023), 10L)
  expect_equal(unique(d2023$ano), 2023L)
  expect_equal(sum(is.na(d2023[, month.abb_pt <- c(
    "jan", "fev", "mar", "abr", "mai", "jun",
    "jul", "ago", "set", "out", "nov", "dez"
  )])), 5L)

  expect_error(
    ler_faturamento_anual(arq_2023, 2023.5),
    class = "faturamentovarejo_argumento_invalido"
  )
  expect_error(
    ler_faturamento_anual("nao_existe.csv", 2023L),
    class = "faturamentovarejo_arquivo_inexistente"
  )
})

test_that("ler_dados_brutos e conferir_dados_brutos batem com o LEIA-ME.txt", {
  brutos <- ler_dados_brutos()
  expect_named(brutos, c("cadastro", "d2023", "d2024", "d2025"))

  dados <- arrumar_dados(brutos)
  conf <- conferir_dados_brutos(dados)

  expect_equal(conf$ano, c(2023L, 2024L, 2025L))
  expect_equal(conf$n_linhas, c(120L, 120L, 120L))
  expect_equal(conf$meses_ausentes, c(5L, 2L, 3L))
  expect_equal(conf$soma_valores, c(125504.9, 131570.9, 132252.5), tolerance = 1e-6)
})

test_that("leitura rejeita arquivo CSV sem as colunas obrigatorias", {
  arq_tmp <- tempfile(fileext = ".csv")
  on.exit(unlink(arq_tmp), add = TRUE)
  writeLines(c("col_a;col_b", "1;2"), arq_tmp)

  expect_error(
    ler_cadastro(arq_tmp),
    class = "faturamentovarejo_colunas_invalidas"
  )
  expect_error(
    ler_faturamento_anual(arq_tmp, 2023L),
    class = "faturamentovarejo_colunas_invalidas"
  )
})
