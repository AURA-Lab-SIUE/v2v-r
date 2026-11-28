# Twitch channel lookup table

One row per channel in
[twitch_chat_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat_sample.md),
with the channel-level labels the Chapter 11 analysis uses. Load it with
[`twitch_channels()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_channels.md),
which also documents the two judgment calls inside it (the non-gaming
category list and the 5,000 and 20,000 viewer cutoffs).

## Usage

``` r
twitch_channels_sample
```

## Format

A tibble with 50 rows and 6 variables:

- channel:

  character; bare channel name, the join key.

- main_game:

  character; the category the channel streamed most often across its
  snapshots. `NA` for the two channels that never recorded one.

- is_gaming:

  logical; `TRUE` unless `main_game` is on the non-gaming list. `NA`
  when `main_game` is `NA`.

- channel_type:

  factor with levels `gaming` and `non-gaming`; `is_gaming` as words.

- median_viewers:

  numeric; the channel's median concurrent viewers across its snapshots.

- viewer_band:

  factor with levels `small`, `medium`, `large`; `median_viewers` cut at
  5,000 and 20,000.

## Source

Built from
[twitch_streams_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_streams_sample.md)
by `data-raw/build_channels.R`.
