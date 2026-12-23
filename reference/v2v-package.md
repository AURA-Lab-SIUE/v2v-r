# v2v: Companion Package for 'From Vibes to Variables'

The `v2v` package ships the Twitch dataset used throughout the open
textbook *Vibes to Variables: A Methods Package for Students New to
Research, Stats, and Code* and a small set of pedagogical helpers that
the book introduces chapter by chapter.

## Bundled data

[twitch_chat_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat_sample.md)
and
[twitch_streams_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_streams_sample.md)
are the canonical shipped datasets. They are stratified subsets of a
22-million-row November 2018 dump of public Twitch IRC chat and
concurrent stream metadata. The book's data dictionary has the full
schema and provenance:
<https://aura-lab.siue.edu/v2v/appendices/data-dictionary.html>.

## Pedagogical helpers

- [`setup()`](https://aura-lab-siue.github.io/v2v-r/reference/setup.md)
  validates the student toolchain (Chapter 2)

- [`new_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/new_portfolio.md)
  scaffolds a portfolio project (Chapter 9)

- [`twitch_chat()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat.md)
  /
  [`twitch_streams()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_streams.md)
  load the bundled data (Chapter 9)

- [`sample_messages()`](https://aura-lab-siue.github.io/v2v-r/reference/sample_messages.md)
  draws a stratified sample by channel (kept for earlier work)

- [`reliability()`](https://aura-lab-siue.github.io/v2v-r/reference/reliability.md)
  wraps Cohen's kappa and Krippendorff's alpha (Chapter 10)

- [`clean_dates()`](https://aura-lab-siue.github.io/v2v-r/reference/clean_dates.md)
  converts the bigint millisecond timestamps to POSIXct (kept for
  earlier work)

- [`join_chat_streams()`](https://aura-lab-siue.github.io/v2v-r/reference/join_chat_streams.md)
  asof-joins chat to stream snapshots (kept for earlier work)

- [`twitch_channels()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_channels.md)
  loads the channel lookup table (Chapter 11)

- [`twitch_viewers_over_time()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_viewers_over_time.md)
  loads six-hour viewer totals (Chapter 12)

- [`pretty_table()`](https://aura-lab-siue.github.io/v2v-r/reference/pretty_table.md)
  and
  [`theme_v2v()`](https://aura-lab-siue.github.io/v2v-r/reference/theme_v2v.md)
  format tables and plots (Chapter 12)

- [`run_t_test()`](https://aura-lab-siue.github.io/v2v-r/reference/run_t_test.md)
  and
  [`run_chi_square()`](https://aura-lab-siue.github.io/v2v-r/reference/run_chi_square.md)
  run the two tests (kept for earlier work)

- [`deploy_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/deploy_portfolio.md)
  publishes the project to GitHub Pages (Chapter 14)

## Citation

Leith, A. P. (2026). *Vibes to Variables: A Methods Package for Students
New to Research, Stats, and Code* (3rd ed.). SIUE AURA Lab.
<https://aura-lab.siue.edu/v2v/>

## See also

Useful links:

- <https://aura-lab-siue.github.io/v2v-r/>

- <https://github.com/AURA-Lab-SIUE/v2v-r>

- Report bugs at <https://github.com/AURA-Lab-SIUE/v2v-r/issues>

## Author

**Maintainer**: Alex P. Leith <aleith@siue.edu>
([ORCID](https://orcid.org/0000-0003-1310-6763))
