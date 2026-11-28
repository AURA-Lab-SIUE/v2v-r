# Twitch chat-message sample

A stratified random sample of ~35,000 chat messages from 50 Twitch
channels active in the November 18-24, 2018 window. The 50 channels are
drawn from a population of 1,690 channels with both chat and stream
presence: 8 anchor channels (top-volume, gaming/non-gaming variety) plus
42 additional channels stratified by chat-volume decile to represent the
long tail.

## Usage

``` r
twitch_chat_sample
```

## Format

A tibble with ~35,000 rows and 5 variables:

- id:

  integer; surrogate primary key from the source database.

- channel:

  character; one of 50 distinct channels. Eight are **anchor channels**
  referenced repeatedly throughout the textbook: `xqcow`, `forsen`,
  `sodapoppin`, `asmongold`, `loltyler1`, `disguisedtoast`,
  `giantwaffle`, `bobross`. The remaining 42 are drawn from the
  chat-volume distribution as a stratified random sample, ensuring the
  broader Twitch ecology is visible. In the raw dump these channel names
  are prefixed with `#` (IRC convention); the prefix has been stripped
  here so that `channel` joins cleanly to
  [twitch_streams_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_streams_sample.md).
  Recovering the IRC representation is a Chapter 11 exercise.

- sender:

  character; pseudonymous Twitch username, public on the IRC feed.

- message:

  character; UTF-8 message text, up to 501 characters in this sample.
  Four messages are `NA`: they were empty in the source and carry no
  text, so [`nchar()`](https://rdrr.io/r/base/nchar.html) returns `NA`
  for them and every `na.rm` summary drops them. The 509-character
  maximum quoted in the project data report is the maximum of the full
  source population, not of this extract. Includes Twitch emote tokens
  (`LULW`, `OMEGALUL`, `monkaS`, `Pog`, `Kappa`, ...) as first-class
  lexical items; do not strip them during normal preprocessing.

- date:

  numeric; Unix epoch in **milliseconds** (not seconds). Convert with
  [`clean_dates()`](https://aura-lab-siue.github.io/v2v-r/reference/clean_dates.md)
  or `as.POSIXct(date / 1000, origin = "1970-01-01", tz = "UTC")`.

## Source

1.6 GB (1,717,079,040 byte) tar-format `pg_dump` archive, filename
`twitch_backup` with no extension, held on the lab's One Touch volume at
`nonacademic/D_drive/Dissertation/Data/twitch_backup`. The path
`D:/hub/archive/grad-school/dissertation/twitch_backup.sql` cited in
earlier versions was a Windows drive letter that no longer resolves, and
named the wrong extension and archive format. (Alex Leith dissertation
backup, November 2018). Sampled with `set.seed(20261113)`. See
`data-raw/manifest.json` (or the V2V data report) for the full sampling
design, per-channel breakdown, and chapter-keyed analytical results.

## Details

Each channel contributes up to 1,000 messages to the sample. Channels
with fewer than 1,000 messages during the collection window contribute
everything they have; this is why the total is below the theoretical
50,000 ceiling. Encountering channels with very few messages is itself
part of the population structure students should see.

## License

CC BY 4.0 (see `LICENSE-DATA.md`). The underlying messages are public
Twitch content and remain subject to Twitch's terms.
