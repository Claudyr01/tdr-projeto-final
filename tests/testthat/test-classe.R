test_that("new_faturamento e faturamento constroem e validam a classe S3", {
  fat <- faturamento()

  expect_s3_class(fat, "faturamento")
  expect_s3_class(fat, "tbl_df")
  expect_equal(nrow(fat), 360L)

  expect_error(
    new_faturamento(list(a = 1)),
    class = "faturamentovarejo_classe_invalida"
  )

  df_incompleto <- as.data.frame(fat)[, c("codigo", "ano")]
  expect_error(
    new_faturamento(df_incompleto),
    class = "faturamentovarejo_colunas_invalidas"
  )

  df_tipo_errado <- fat
  df_tipo_errado$faturamento <- as.character(df_tipo_errado$faturamento)
  expect_error(
    new_faturamento(df_tipo_errado),
    class = "faturamentovarejo_tipos_invalidos"
  )
})

test_that("print.faturamento exibe cabecalho esperado e retorna invisivelmente", {
  fat <- faturamento()
  saida <- capture.output(ret <- withVisible(print(fat)))

  expect_false(ret$visible)
  expect_identical(ret$value, fat)
  expect_match(saida[1L], "<faturamento: 10 unidades \\| periodo 2023-2025")
  expect_match(saida[1L], "350 medicoes validas \\(10 ausentes\\)>")
})

test_that("summary.faturamento e print.summary.faturamento funcionam corretamente", {
  fat <- faturamento()
  res <- summary(fat)

  expect_s3_class(res, "summary.faturamento")
  expect_named(res, c("por_categoria", "por_ano", "por_unidade"))
  expect_equal(nrow(res$por_categoria), 3L)
  expect_equal(nrow(res$por_ano), 3L)
  expect_equal(nrow(res$por_unidade), 10L)

  saida <- capture.output(ret <- withVisible(print(res)))
  expect_false(ret$visible)
  expect_identical(ret$value, res)
  expect_match(saida[1L], "Resumo do Faturamento da Rede de Varejo")
})

test_that("plot.faturamento executa sem erros e retorna invisivelmente", {
  fat <- faturamento()
  grDevices::pdf(NULL)
  on.exit(grDevices::dev.off(), add = TRUE)

  ret <- withVisible(plot(fat))
  expect_false(ret$visible)
  expect_identical(ret$value, fat)
})

test_that("autoplot.faturamento retorna um objeto ggplot valido", {
  testthat::skip_if_not_installed("ggplot2")
  fat <- faturamento()
  p <- ggplot2::autoplot(fat)

  expect_s3_class(p, "ggplot")
})
