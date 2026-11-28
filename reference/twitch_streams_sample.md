# Twitch stream-snapshot sample

Concurrent stream metadata for the same 50 channels and the same
collection window as
[twitch_chat_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat_sample.md).
Unlike the chat sample, the full focal-channel coverage is shipped
without sampling, because the underlying snapshot count is small enough
to bundle in entirety.

## Usage

``` r
twitch_streams_sample
```

## Format

A tibble with ~32,000 rows and 6 variables:

- id:

  integer; surrogate primary key.

- channel:

  character; bare channel name (no `#` prefix); matches
  [twitch_chat_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat_sample.md)\$channel.

- title:

  character; current stream title at snapshot time. Some rows have a
  NULL title in this fixture.

- game:

  character; current Twitch category at snapshot time. Some rows have a
  NULL game. The category set spans gaming (League of Legends, Rocket
  League, World of Warcraft, Skyrim, Fortnite, ...) and non-gaming (Just
  Chatting, Art, Music & Performing Arts, Sports & Fitness, Talk Shows &
  Podcasts).

- viewers:

  integer; concurrent viewer count as reported by Twitch at snapshot
  time. Not de-botted; treat as Twitch's stated count, not a
  ground-truth audience measure.

- date:

  numeric; Unix epoch in **milliseconds**; same conversion rule as
  [twitch_chat_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat_sample.md)\$date.

## Source

Same provenance as
[twitch_chat_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat_sample.md).
Snapshots are taken on roughly minute-scale cadence per channel during
the collection window 2018-11-18 to 2018-11-24.

## License

CC BY 4.0 (see `LICENSE-DATA.md`). The underlying messages are public
Twitch content and remain subject to Twitch's terms.
