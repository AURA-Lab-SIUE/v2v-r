test_that("theme_v2v() does not need ggplot2 attached", {
  # The operator must come from the package's own imports, not from library(ggplot2).
  imports <- parent.env(asNamespace("v2v"))
  expect_true(exists("%+replace%", envir = imports, inherits = FALSE))
})
