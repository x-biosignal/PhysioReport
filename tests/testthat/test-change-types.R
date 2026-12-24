test_that("a factor code cannot become an outcome or a threshold", {
  args <- list(pre = 4, post = 8, mdc = 1, mcid = 2)
  for (nm in names(args)) {
    bad <- args
    bad[[nm]] <- factor(bad[[nm]])
    expect_error(do.call(annotateChange, bad), paste0(nm, ".*numeric"))
  }
  expect_error(annotateChange(factor("4"), factor("8"), 1, 2), "numeric")
  expect_error(annotateChange(c("4", "8"), 1:2, 1, 2), "numeric")
  expect_true(is.na(annotateChange(NA, 8, 1, 2)$exceeds_mcid))
  expect_equal(annotateChange(4L, 8L, 1, 2)$change, 4)
})
