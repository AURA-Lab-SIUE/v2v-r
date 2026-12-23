# Cross-tabulate two categories

Counts every pair of two categorical columns and lays the counts out as
a grid, one row per level of `row` and one column per level of `col`,
then the same grid as shares (each row adds up to 1). Rows missing
either column are dropped first. This is the table a chi-square test
reads. Introduced in Chapter 12.

## Usage

``` r
crosstab(data, row, col)
```

## Arguments

- data:

  A data frame.

- row, col:

  Unquoted column names: `row` becomes the rows of the grid, `col` the
  columns.

## Value

A list (returned invisibly) with `counts` and `shares`, both tibbles
with one row per level of `row`, and `n`, the rows counted.

## Details

The same table without v2v is `count(row, col)` followed by
`pivot_wider(names_from = col, values_from = n, values_fill = 0)`; the
function prints that equivalent the first time it runs.

## Examples

``` r
analysis <- dplyr::left_join(twitch_chat(), twitch_channels(), by = "channel")
#> twitch_channels() is the same as: 
#>   streams %>%
#>     filter(!is.na(game)) %>%
#>     count(channel, game) %>%
#>     group_by(channel) %>%
#>     slice_max(n, n = 1, with_ties = FALSE) %>%
#>     ungroup() %>%
#>     mutate(is_gaming = !(game %in% c(
#>       "Art", "ASMR", "Beauty & Body Art", "Creative", "Food & Drink",
#>       "IRL", "Just Chatting", "Makers & Crafting", "Music",
#>       "Music & Performing Arts", "Science & Technology",
#>       "Sports & Fitness", "Talk Shows & Podcasts", "Travel & Outdoors"
#>     ))) %>%
#>     select(channel, main_game = game, is_gaming) %>%
#>     right_join(distinct(streams, channel), by = "channel")
#> It also adds the audience columns. See ?twitch_channels.
#> This message is displayed once per session.
crosstab(analysis, viewer_band, channel_type)
#> crosstab() is the same as: count(viewer_band, channel_type) then pivot_wider(names_from = channel_type, values_from = n, values_fill = 0)
#> This message is displayed once per session.
#> Counts: viewer_band (rows) by channel_type (columns), 34766 rows counted
#> # A tibble: 3 × 3
#>   viewer_band gaming `non-gaming`
#>   <fct>        <int>        <int>
#> 1 small        25309         2457
#> 2 medium        4000         1000
#> 3 large         2000            0
#> Shares: each row of viewer_band adds up to 1
#> # A tibble: 3 × 3
#>   viewer_band gaming `non-gaming`
#>   <fct>        <dbl>        <dbl>
#> 1 small        0.912        0.088
#> 2 medium       0.8          0.2  
#> 3 large        1            0    
```
