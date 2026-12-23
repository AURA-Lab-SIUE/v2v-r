# Load the channel lookup table

Returns
[twitch_channels_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_channels_sample.md):
one row per channel in the course data, with the labels the Chapter 11
analysis joins onto every message. The worksheet step is a single join:

## Usage

``` r
twitch_channels()
```

## Value

A tibble with 50 rows and 6 columns: `channel`, `main_game`,
`is_gaming`, `channel_type` (a factor: gaming, non-gaming),
`median_viewers`, and `viewer_band` (a factor: small, medium, large).

## Details

    channels <- twitch_channels()

    analysis <- chat_streams %>%
      left_join(channels, by = "channel")

Two decisions sit inside this table, and a reviewer may challenge
either:

- **Which categories are not games.** A channel is `is_gaming = TRUE`
  unless the category it streamed most often is one of: Art, ASMR,
  Beauty & Body Art, Creative, Food & Drink, IRL, Just Chatting, Makers
  & Crafting, Music, Music & Performing Arts, Science & Technology,
  Sports & Fitness, Talk Shows & Podcasts, Travel & Outdoors.

- **Where the audience bands are cut.** `viewer_band` is `small` below
  5,000 median viewers, `medium` from 5,000 to 20,000, and `large` above
  20,000.

Two channels never recorded a category in any snapshot, so their
`main_game`, `is_gaming`, and `channel_type` are `NA`. After the join,
the 501 messages from those channels carry `NA` too. That is the honest
answer, not a bug.

The table is built by `data-raw/build_channels.R` in the package source,
which shows the full dplyr pipeline (count the snapshots per channel and
category, keep each channel's most frequent one, take each channel's
median viewers, and cut the bands). The first call in a session also
prints the steps that set `main_game` and `is_gaming`, with the category
list; set `options(v2v.show_equivalent = FALSE)` to turn that message
off.

## Examples

``` r
library(v2v)

channels <- twitch_channels()
channels
#> # A tibble: 50 × 6
#>    channel         main_game   is_gaming channel_type median_viewers viewer_band
#>    <chr>           <chr>       <lgl>     <fct>                 <dbl> <fct>      
#>  1 704cb1fgnty     NA          NA        NA                   16978  medium     
#>  2 animeilluminati Tekken 7    TRUE      gaming                 839  small      
#>  3 asmongold       World of W… TRUE      gaming               21548. large      
#>  4 avew1004        Hearthstone TRUE      gaming                   3  small      
#>  5 bobross         Art         FALSE     non-gaming            3210. small      
#>  6 bustaj          Hearthstone TRUE      gaming                  47  small      
#>  7 chapo           Smite       TRUE      gaming                 535  small      
#>  8 chemicaldragoon Fortnite    TRUE      gaming                1166  small      
#>  9 clintstevens    Pokemon: L… TRUE      gaming                4225  small      
#> 10 crayator        Fortnite    TRUE      gaming                2508  small      
#> # ℹ 40 more rows
```
