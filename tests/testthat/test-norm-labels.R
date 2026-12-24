test_that("numeric labels have the same scale in scores, models and plots", {
  ref <- NormativeModel(factor("100"), factor("10"))
  v <- factor(c("110", "80", NA))
  expect_equal(normativeZScore(v, ref), c(1, -2, NA))
  p <- plotNormativeBand(v, ref, annotate_z = FALSE)
  expect_equal(p$layers[[length(p$layers)]]$data$obs, c(110, 80, NA))
  expect_error(normativeZScore(factor("invalid"), ref), "numeric")
  expect_error(NormativeModel(10, factor("0")), "positive")
})
