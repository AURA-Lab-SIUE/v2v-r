# Load Twitch stream snapshots

Returns the bundled
[twitch_streams_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_streams_sample.md)
tibble with optional filtering. Same usage shape as
[`twitch_chat()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat.md).

## Usage

``` r
twitch_streams(channels = NULL, games = NULL)
```

## Arguments

- channels:

  Optional character vector of channel names. Exact, case-sensitive
  match against the bare channel name.

- games:

  Optional character vector of game (Twitch category) names. Exact,
  case-sensitive match. NULL games are excluded when `games` is
  non-NULL.

## Value

A tibble with the same six columns as
[twitch_streams_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_streams_sample.md).

## Examples

``` r
library(v2v)

# Full sample
streams <- twitch_streams()

# Bob Ross's Art-category snapshots
streams <- twitch_streams(channels = "bobross", games = "Art")

# All non-gaming snapshots across the focal set
streams <- twitch_streams(games = c("Just Chatting", "Art"))
```
