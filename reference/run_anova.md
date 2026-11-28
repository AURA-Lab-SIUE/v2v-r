# One-way ANOVA with eta squared

Wraps [`stats::aov()`](https://rdrr.io/r/stats/aov.html) for one numeric
outcome across three or more groups, and adds eta squared and omega
squared as the effect-size measures, Welch's F (which does not assume
equal spread), and Tukey's pairwise follow-up. Prints a student-legible
summary and returns the full results invisibly. Introduced in Chapter
13.

## Usage

``` r
run_anova(data, value, group)
```

## Arguments

- data:

  A data frame containing the value and group columns.

- value:

  Unquoted name of the numeric outcome variable.

- group:

  Unquoted name of the grouping variable, with three or more distinct
  non-NA levels.

## Value

A list (returned invisibly) with `f`, `df_between`, `df_within`,
`p_value`, `eta_squared`, `omega_squared`, `n`, `groups` (a tibble of n,
mean, and SD per level), `welch`, `tukey` (a tibble of pairwise
differences), `interpretation`, and `raw` (the
[`stats::aov()`](https://rdrr.io/r/stats/aov.html) fit).

## Details

Eta squared benchmarks (Cohen, 1988): .01 = small, .06 = medium, .14 =
large.

## Examples

``` r
analysis <- dplyr::left_join(twitch_chat(), twitch_channels(), by = "channel")
analysis <- dplyr::mutate(analysis, message_length = nchar(message))
run_anova(analysis, value = message_length, group = viewer_band)
#> One-way ANOVA
#> message_length by viewer_band
#>   small                  n = 27765, mean = 29.51, SD = 38.74
#>   medium                 n = 5501, mean = 30.14, SD = 53.88
#>   large                  n = 1997, mean = 18.76, SD = 31.09
#>   F                      66.20
#>   df                     2, 35260
#>   p-value                < .001
#>   Eta squared            0.004  (negligible)
#>   Omega squared          0.004
#>   Welch's ANOVA          F = 109.83, p < .001
#>   The groups differ by a statistically significant, negligible amount.
#>   Tukey's pairwise follow-up (adjusted p):
#>     medium-small                 diff = 0.63, p = .550
#>     large-small                  diff = -10.75, p < .001
#>     large-medium                 diff = -11.38, p < .001
#>   The same test without v2v:
#>     fit <- aov(message_length ~ viewer_band, data = analysis)
#>     summary(fit)
#>     effectsize::eta_squared(fit)
#>     TukeyHSD(fit)
```
