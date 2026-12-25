test_that("theme_v2v() does not need ggplot2 attached", {
  # The operator must come from the package's own imports, not from library(ggplot2).
  imports <- parent.env(asNamespace("v2v"))
  expect_true(exists("%+replace%", envir = imports, inherits = FALSE))
})

test_that("theme_v2v() leaves room around panel names", {
  # With no margin, the strip is as tall as the capitals and cuts off g, p, and y.
  margins <- as.numeric(ggplot2::calc_element("strip.text.x", theme_v2v())$margin)
  expect_true(all(margins >= 4))
})
