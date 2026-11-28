# Concurrent viewers over time, by game category

Total concurrent viewers in each six-hour block of the collection
window, for the five most-streamed game categories, with every other
category lumped into `Other`. This is the table the Chapter 12 line
chart draws. It was built from
[`twitch_streams()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_streams.md)
by `data-raw/build_viewers.R` in the package source:
[`clean_dates()`](https://aura-lab-siue.github.io/v2v-r/reference/clean_dates.md)
for the time, `floor_date()` for the six-hour blocks, `fct_lump_n()` for
the top five, then
[`group_by()`](https://dplyr.tidyverse.org/reference/group_by.html) and
`summarize(sum(viewers))`.

## Usage

``` r
twitch_viewers_over_time()
```

## Value

A tibble with `six_hour` (POSIXct, UTC), `category` (factor), and
`total_viewers`.

## Examples

``` r
twitch_viewers_over_time()
#> # A tibble: 97 × 3
#>    six_hour            category                           total_viewers
#>    <dttm>              <fct>                                      <int>
#>  1 2018-11-18 18:00:00 Art                                       238217
#>  2 2018-11-18 18:00:00 Just Chatting                            2034123
#>  3 2018-11-18 18:00:00 Pokemon: Let's Go, Pikachu!/Eevee!         99909
#>  4 2018-11-18 18:00:00 Other                                    4333423
#>  5 2018-11-19 00:00:00 Art                                       870710
#>  6 2018-11-19 00:00:00 Fortnite                                  258780
#>  7 2018-11-19 00:00:00 Just Chatting                            4312125
#>  8 2018-11-19 00:00:00 Pokemon: Let's Go, Pikachu!/Eevee!       1991196
#>  9 2018-11-19 00:00:00 Other                                    6933016
#> 10 2018-11-19 06:00:00 Art                                        12444
#> # ℹ 87 more rows
```
