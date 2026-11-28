# Load Twitch chat messages

Returns the bundled
[twitch_chat_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat_sample.md)
tibble with optional filtering. The Chapter 9 first-contact pattern is
`chat <- v2v::twitch_chat()` with no arguments. Filtering by channel or
by random subsample is introduced in Chapter 10.

## Usage

``` r
twitch_chat(channels = NULL, n = NULL)
```

## Arguments

- channels:

  Optional character vector of channel names. If supplied, only messages
  from those channels are returned. Matching is exact and case-sensitive
  against the bare channel name (no `#` prefix).

- n:

  Optional integer. If supplied, a uniform random sample of `n` rows is
  drawn after the channel filter. Set the random seed with
  [`set.seed()`](https://rdrr.io/r/base/Random.html) before calling for
  reproducible draws.

## Value

A tibble with the same five columns as
[twitch_chat_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat_sample.md).

## Examples

``` r
library(v2v)

# Full sample
chat <- twitch_chat()

# Two channels
chat <- twitch_chat(channels = c("bobross", "xqcow"))

# Random subsample of 500 from one channel
set.seed(42)
chat <- twitch_chat(channels = "forsen", n = 500)
```
