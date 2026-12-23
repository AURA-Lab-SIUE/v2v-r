# Chi-square test of independence with Cramer's V

Wraps [`stats::chisq.test()`](https://rdrr.io/r/stats/chisq.test.html)
and computes Cramer's V as the effect-size measure. Prints a
student-legible summary and returns the full results invisibly.

## Usage

``` r
run_chi_square(data, x, y)
```

## Arguments

- data:

  A data frame.

- x:

  \<[`tidy-select`](https://dplyr.tidyverse.org/reference/dplyr_tidy_select.html)\>
  Unquoted name of the first categorical variable.

- y:

  \<[`tidy-select`](https://dplyr.tidyverse.org/reference/dplyr_tidy_select.html)\>
  Unquoted name of the second categorical variable.

## Value

A list (returned invisibly) with elements `chi_sq`, `df`, `p_value`,
`cramers_v`, `interpretation`, and `raw`.

## Details

Chapter 13 teaches the plain calls,
[`chisq.test()`](https://rdrr.io/r/stats/chisq.test.html) and
`effectsize::cramers_v()`; this helper stays for work already written
with it.

Cramer's V benchmarks (Cohen, 1988): 0.1 = small, 0.3 = medium, 0.5 =
large.

## Examples

``` r
library(v2v)
library(dplyr)

streams <- twitch_streams() %>%
  filter(!is.na(game)) %>%
  mutate(
    is_gaming   = !(game %in% c("Art", "Just Chatting", "Music")),
    viewer_band = cut(viewers, breaks = c(0, 5000, 20000, Inf),
                      labels = c("small", "medium", "large"))
  )

run_chi_square(streams, x = is_gaming, y = viewer_band)
#> Chi-square test of independence
#> is_gaming by viewer_band
#>   N                       32180
#>   Chi-squared             1079.57
#>   df                      2
#>   p-value                 < .001
#>   Cramer's V              0.18  (small)
#>   Smallest expected count 747.01
#>   Expected counts if the two were unrelated (each should be at least 5):
#>     is_gaming   small medium large
#>         FALSE  4554.3 2470.7   747
#>         TRUE  14302.7 7759.3  2346
#>   Standardized residuals (beyond 2 or -2 drives the result):
#>     is_gaming  small medium  large
#>         FALSE  32.39 -23.07 -17.68
#>         TRUE  -32.39  23.07  17.68
#>   The association between is_gaming and viewer_band is statistically significant and small in size.
#>   The same test without v2v:
#>     chisq.test(xtabs(~ is_gaming + viewer_band, data = streams))
#>     effectsize::cramers_v(xtabs(~ is_gaming + viewer_band, data = streams), adjust = FALSE)
```
