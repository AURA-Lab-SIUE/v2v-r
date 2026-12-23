# Join chat messages to the nearest-prior stream snapshot

For each row in `chat`, finds the most recent row in `streams` for the
same channel where `streams$ts <= chat$ts` and attaches the snapshot's
`game`, `viewers`, and (when present) `is_gaming` columns. Chat messages
arrive in continuous time and stream metadata in periodic snapshots, and
an asof join is the bridge. Chapter 11 teaches the same join with
[`left_join()`](https://dplyr.tidyverse.org/reference/mutate-joins.html)
and [`join_by()`](https://dplyr.tidyverse.org/reference/join_by.html);
this function stays for work already written with it.

## Usage

``` r
join_chat_streams(chat, streams)
```

## Arguments

- chat:

  A tibble with at least `channel` and `ts` columns (and any other
  columns you want preserved through the join). Typically the output of
  [`twitch_chat()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat.md)
  with `ts <- clean_dates(date)` applied.

- streams:

  A tibble with at least `channel`, `ts`, `game`, and `viewers` columns.
  An `is_gaming` column is included in the result if present in
  `streams`. The first call in a session also prints the plain dplyr
  join this function stands for,
  `left_join(chat, streams, by = join_by(channel, closest(ts >= snapshot_ts)))`,
  with the snapshot's `ts` renamed to `snapshot_ts` first. Set
  `options(v2v.show_equivalent = FALSE)` to turn that message off.

## Value

A tibble with the same rows as `chat` (sorted by channel and time), its
own columns unchanged, including `ts`, plus the matched stream columns:
`snapshot_ts` (the time of the snapshot that matched), `game`,
`viewers`, and optionally `is_gaming`. Chat rows with no prior stream
snapshot for their channel will have NA in the stream columns; on the
focal corpus this is 11 of 35,267 rows (0.03%).

## Details

Both inputs must have a `ts` column of class POSIXct. Build it with
[`clean_dates()`](https://aura-lab-siue.github.io/v2v-r/reference/clean_dates.md)
before calling.

## Examples

``` r
library(v2v)
library(dplyr)
#> 
#> Attaching package: ‘dplyr’
#> The following objects are masked from ‘package:stats’:
#> 
#>     filter, lag
#> The following objects are masked from ‘package:base’:
#> 
#>     intersect, setdiff, setequal, union

chat <- twitch_chat() %>%
  mutate(ts = clean_dates(date))
streams <- twitch_streams() %>%
  mutate(ts = clean_dates(date))

joined <- join_chat_streams(chat, streams)
#> join_chat_streams() is the same as: left_join(chat, streams, by = join_by(channel, closest(ts >= snapshot_ts)))
#> This message is displayed once per session.
joined %>% count(game, sort = TRUE) %>% head(10)
#> # A tibble: 10 × 2
#>    game                                   n
#>    <chr>                              <int>
#>  1 League of Legends                   3998
#>  2 Fortnite                            3617
#>  3 Just Chatting                       3016
#>  4 Hearthstone                         3003
#>  5 Call of Duty: Black Ops 4           2000
#>  6 Overwatch                           2000
#>  7 Pokemon: Let's Go, Pikachu!/Eevee!  1890
#>  8 Counter-Strike: Global Offensive    1683
#>  9 Marbles On Stream                   1490
#> 10 Artifact                            1194
```
