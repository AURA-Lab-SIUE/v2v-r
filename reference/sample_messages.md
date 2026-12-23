# Draw a stratified sample of chat messages by channel

Returns a balanced sample with `n_per_channel` rows from each distinct
value of `chat$channel`. Channels with fewer than `n_per_channel` rows
contribute all of their rows. A plain
[`dplyr::slice_sample()`](https://dplyr.tidyverse.org/reference/slice.html)
over the whole table covers channels unevenly, because their volumes
differ.

## Usage

``` r
sample_messages(chat, n_per_channel = 100, seed = 20261113)
```

## Arguments

- chat:

  A tibble with a `channel` column (typically the output of
  [`twitch_chat()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat.md)).

- n_per_channel:

  Integer number of rows to draw per channel. Default `100` is
  calibrated for in-class coding exercises.

- seed:

  Integer RNG seed. Default `20261113` matches the seed used to build
  the shipped fixture, so the same call returns the same sample across
  runs.

## Value

A tibble with the same columns as `chat`, with up to
`n_per_channel * dplyr::n_distinct(chat$channel)` rows.

## Details

Chapter 10 teaches the same draw as a pipeline:
[`set.seed()`](https://rdrr.io/r/base/Random.html), then
`group_by(channel) %>% slice_sample(n = 30) %>% ungroup()`. This
function stays for work already written with it.

## Examples

``` r
library(v2v)

# Default: up to 100 messages from each channel
sample_messages(twitch_chat())
#> # A tibble: 4,240 × 5
#>          id channel     sender                 message                      date
#>       <int> <chr>       <chr>                  <chr>                       <dbl>
#>  1 21513383 704cb1fgnty ahmedbadiwy            "Arabic"                  1.54e12
#>  2 21505722 704cb1fgnty lacari_myfave_trihard1 "TriHard"                 1.54e12
#>  3 21517796 704cb1fgnty attiluh                "ANELE"                   1.54e12
#>  4 21517610 704cb1fgnty kbyerc                 "\\ANELE/"                1.54e12
#>  5 21519827 704cb1fgnty jake3bo                "boom"                    1.54e12
#>  6 21516532 704cb1fgnty kbyerc                 "ANELE"                   1.54e12
#>  7 21518818 704cb1fgnty kbyerc                 "\\ ANELE / \\ ANELE / \… 1.54e12
#>  8 21519530 704cb1fgnty attiluh                "ANELE 💥"                1.54e12
#>  9 21507214 704cb1fgnty lacari_myfave_trihard1 "TriHard TriHard TriHard" 1.54e12
#> 10 21516054 704cb1fgnty lacari_myfave_trihard1 "ANELE ANELE ANELE"       1.54e12
#> # ℹ 4,230 more rows

# Larger per-channel draw for a reliability exercise
sample_messages(twitch_chat(), n_per_channel = 250)
#> # A tibble: 10,327 × 5
#>          id channel     sender                 message                      date
#>       <int> <chr>       <chr>                  <chr>                       <dbl>
#>  1 21513383 704cb1fgnty ahmedbadiwy            "Arabic"                  1.54e12
#>  2 21505722 704cb1fgnty lacari_myfave_trihard1 "TriHard"                 1.54e12
#>  3 21517796 704cb1fgnty attiluh                "ANELE"                   1.54e12
#>  4 21517610 704cb1fgnty kbyerc                 "\\ANELE/"                1.54e12
#>  5 21519827 704cb1fgnty jake3bo                "boom"                    1.54e12
#>  6 21516532 704cb1fgnty kbyerc                 "ANELE"                   1.54e12
#>  7 21518818 704cb1fgnty kbyerc                 "\\ ANELE / \\ ANELE / \… 1.54e12
#>  8 21519530 704cb1fgnty attiluh                "ANELE 💥"                1.54e12
#>  9 21507214 704cb1fgnty lacari_myfave_trihard1 "TriHard TriHard TriHard" 1.54e12
#> 10 21516054 704cb1fgnty lacari_myfave_trihard1 "ANELE ANELE ANELE"       1.54e12
#> # ℹ 10,317 more rows
```
