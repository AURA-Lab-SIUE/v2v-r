# Welch two-sample t-test with Cohen's d

Wraps [`stats::t.test()`](https://rdrr.io/r/stats/t.test.html) (Welch
variant, unequal-variance default) and computes Cohen's d as the
effect-size measure. Prints a student-legible summary and returns the
full results invisibly for further inspection.

## Usage

``` r
run_t_test(data, value, group)
```

## Arguments

- data:

  A data frame containing the value and group columns.

- value:

  \<[`tidy-select`](https://dplyr.tidyverse.org/reference/dplyr_tidy_select.html)\>
  Unquoted name of the numeric outcome variable (e.g.,
  `message_length`).

- group:

  \<[`tidy-select`](https://dplyr.tidyverse.org/reference/dplyr_tidy_select.html)\>
  Unquoted name of the grouping variable. Must have exactly two distinct
  non-NA levels.

## Value

A list (returned invisibly) with elements `t`, `df`, `p_value`,
`mean_a`, `mean_b`, `cohens_d`, `interpretation`, and `raw` (the
underlying [`stats::t.test()`](https://rdrr.io/r/stats/t.test.html)
result).

## Details

Chapter 13 teaches the plain calls,
[`t.test()`](https://rdrr.io/r/stats/t.test.html) and
`effectsize::cohens_d()`; this helper stays for work already written
with it.

Cohen's d benchmarks (Cohen, 1988): 0.2 = small, 0.5 = medium, 0.8 =
large. Below 0.2 is described as negligible.

## Examples

``` r
library(v2v)
library(dplyr)

chat <- twitch_chat() %>%
  mutate(message_length = nchar(message))

channel_type <- twitch_streams() %>%
  filter(!is.na(game)) %>%
  count(channel, game) %>%
  group_by(channel) %>%
  slice_max(n, n = 1, with_ties = FALSE) %>%
  ungroup() %>%
  mutate(is_gaming = !(game %in% c("Art", "Just Chatting", "Music"))) %>%
  select(channel, is_gaming)

analysis <- chat %>% left_join(channel_type, by = "channel")

run_t_test(analysis, value = message_length, group = is_gaming)
#> Welch two-sample t-test
#> message_length by is_gaming
#>   FALSE                  n = 3429, mean = 33.80, SD = 60.90
#>   TRUE                   n = 31333, mean = 28.48, SD = 38.46
#>   Difference             5.32
#>   t                      5.00
#>   df                     3732.9
#>   p-value                < .001
#>   Cohen's d              0.13  (negligible)
#>   FALSE and TRUE differ by a statistically significant, negligible amount.
#>   The same test without v2v:
#>     t.test(message_length ~ is_gaming, data = analysis)
#>     effectsize::cohens_d(message_length ~ is_gaming, data = analysis)
```
