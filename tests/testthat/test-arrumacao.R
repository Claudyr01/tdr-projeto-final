test_that("arrumar_dados empilha anos, ordena meses e calcula medida relativa", {
  brutos <- ler_dados_brutos()
  dados <- arrumar_dados(brutos)

  expect_s3_class(dados, "tbl_df")
  expect_equal(nrow(dados), 360L)
  expect_named(
    dados,
    c("codigo", "ano", "mes", "faturamento", "nome", "formato", "area_m2", "medida_relativa")
  )

  meses_esperados <- c(
    "jan", "fev", "mar", "abr", "mai", "jun",
    "jul", "ago", "set", "out", "nov", "dez"
  )
  expect_true(is.ordered(dados$mes))
  expect_equal(levels(dados$mes), meses_esperados)

  expect_false("LJ01" %in% dados$codigo)
  expect_equal(dplyr::n_distinct(dados$codigo), 10L)

  expect_equal(
    dados$medida_relativa,
    dados$faturamento / dados$area_m2,
    tolerance = 1e-12
  )
})

test_that("arrumar_dados detecta lista invalida, colunas faltantes e cadastro duplicado", {
  expect_error(
    arrumar_dados(list(cadastro = data.frame())),
    class = "faturamentovarejo_argumento_invalido"
  )

  brutos <- ler_dados_brutos()
  brutos_dup <- brutos
  brutos_dup$cadastro <- rbind(brutos_dup$cadastro, brutos_dup$cadastro[1L, ])

  expect_error(
    arrumar_dados(brutos_dup),
    class = "faturamentovarejo_cadastro_duplicado"
  )

  brutos_sem_col <- brutos
  brutos_sem_col$d2023$jan <- NULL

  expect_error(
    arrumar_dados(brutos_sem_col),
    class = "faturamentovarejo_colunas_invalidas"
  )
})
