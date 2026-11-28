# Flag the outliers in a number, by group

Returns the rows whose `value` lies beyond the whiskers of its group's
boxplot: more than 1.5 times the interquartile range above the third
quartile or below the first. These are the points a boxplot draws on
their own. Introduced in Chapter 12 (MC 501 diagnostics).

## Usage

``` r
flag_outliers(data, value, group)
```

## Arguments

- data:

  A data frame.

- value:

  Unquoted name of the numeric column.

- group:

  Unquoted name of the grouping column. Leave it out to treat the whole
  table as one group.

## Value

A tibble of the flagged rows, with the group, the value, and `side`
(`"high"` or `"low"`).

## Examples

``` r
coded <- dplyr::mutate(twitch_chat(), message_length = nchar(message))
flag_outliers(coded, message_length, channel)
#> flag_outliers() is the same as: group_by(channel) then filter(message_length > quantile(message_length, 0.75) + 1.5 * IQR(message_length))
#> This message is displayed once per session.
#> # A tibble: 2,670 × 7
#>    channel    message_length side      id sender          message           date
#>    <chr>               <int> <chr>  <int> <chr>           <chr>            <dbl>
#>  1 xqcow                 441 high     551 prometheanow    TriEasy Clap … 1.54e12
#>  2 xqcow                 206 high    2803 laserfruit      @xQcOW PLAY J… 1.54e12
#>  3 xqcow                 209 high   59516 stolesomelemons WORLD OF LIGH… 1.54e12
#>  4 bobross                76 high  128884 jumpyfishv2     @Greninja110 … 1.54e12
#>  5 xqcow                 179 high  138610 iamhussien      FeelsStrongMa… 1.54e12
#>  6 sodapoppin             75 high  141553 d0noharm        RareParrot ny… 1.54e12
#>  7 sodapoppin            125 high  152457 edve            pepeJAMMER HY… 1.54e12
#>  8 sodapoppin             64 high  163020 rob0___         forsenE GOOD … 1.54e12
#>  9 sodapoppin            197 high  183138 fgtmania        forsenE <3 👉 … 1.54e12
#> 10 sodapoppin             41 high  207039 tomyequest      Restart so we… 1.54e12
#> # ℹ 2,660 more rows
```
