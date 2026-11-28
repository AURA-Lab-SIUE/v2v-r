# Linear regression with one predictor

Wraps [`stats::lm()`](https://rdrr.io/r/stats/lm.html) for one numeric
outcome predicted by one numeric predictor. Prints the slope, the
intercept, the standardized slope, R-squared, and the F-test, and
returns the full results invisibly. Introduced in Chapter 13.

## Usage

``` r
run_regression(data, outcome, predictor)
```

## Arguments

- data:

  A data frame containing the two columns.

- outcome:

  Unquoted name of the numeric outcome variable.

- predictor:

  Unquoted name of the predictor: a number, or a two-level column
  (TRUE/FALSE or a two-level factor), which is coded 0 and 1.

## Value

A list (returned invisibly) with `slope`, `intercept`, `beta` (the
standardized slope), `r_squared`, `f`, `df_model`, `df_residual`,
`p_value`, `n`, and `raw` (the
[`stats::lm()`](https://rdrr.io/r/stats/lm.html) fit).

## Examples

``` r
analysis <- dplyr::mutate(twitch_chat(), message_length = nchar(message),
                          hour = as.integer(format(clean_dates(date), "%H")))
run_regression(analysis, outcome = message_length, predictor = hour)
#> Linear regression
#> message_length predicted by hour
#>   n                      35263
#>   Slope                  0.05  (message_length per unit of hour)
#>   Intercept              28.38
#>   Beta                   0.009  (standardized slope)
#>   R-squared              0.000
#>   F                      2.68 on 1 and 35261 df
#>   p-value                = .102
#>   hour explains 0.0% of the variation in message_length, a not statistically significant amount.
#>   The same test without v2v:
#>     fit <- lm(message_length ~ hour, data = analysis)
#>     summary(fit)
#>     lm.beta::lm.beta(fit)
```
