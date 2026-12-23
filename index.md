# v2v

Companion R package for the open educational resource [*Vibes to
Variables: A Methods Package for Students New to Research, Stats, and
Code*](https://aura-lab.siue.edu/v2v/) by Alex P. Leith. Used in SIUE
MC-451 (Research Methods) and MC-501 (Graduate).

## Part of From Vibes to Variables

[From Vibes to Variables (V2V)](https://aura-lab.siue.edu/v2v/) is the
AURA Lab’s open methods package for teaching media research at Southern
Illinois University Edwardsville. Its parts are built to be used
together:

- [Textbook](https://aura-lab.siue.edu/v2v/)
  ([source](https://github.com/AURA-Lab-SIUE/v2v)): the open textbook
  that carries the arc from research question to published report.
- [Course hub](https://aura-lab.siue.edu/v2v-hub/)
  ([source](https://github.com/AURA-Lab-SIUE/v2v-hub)): the course
  website for MC 451 and MC 501 that sequences the textbook, the labs,
  and the setup guides.
- [v2v R package](https://github.com/AURA-Lab-SIUE/v2v-r) (this
  repository): the companion package with the Twitch practice corpus and
  the helpers the textbook introduces chapter by chapter.
- [Course workspace](https://github.com/AURA-Lab-SIUE/v2v-workspace):
  the VS Code template students copy for journals, reading notes, and
  project work.
- [R Companion](https://github.com/AURA-Lab-SIUE/r-companion): the VS
  Code extension that checks each student’s R setup, installs what is
  missing, and explains common R errors.

A sibling template,
[mc427-codespace](https://github.com/AURA-Lab-SIUE/mc427-codespace),
gives MC 427 Social Media Analytics the same VS Code and R toolchain in
a GitHub Codespace; the R Companion serves MC 427 as well, and the v2v
package is not used there.

## What this package ships

- **`twitch_chat_sample`**: ~35,000 Twitch IRC chat messages from 50
  channels active in the November 18-24, 2018 collection window. Eight
  anchor channels (`xqcow`, `forsen`, `sodapoppin`, `asmongold`,
  `loltyler1`, `disguisedtoast`, `giantwaffle`, `bobross`) are
  referenced repeatedly throughout the textbook. The other 42 are a
  stratified random sample by chat-volume decile from the broader
  population of 1,690 joinable channels, drawn so that Chapter 10’s
  stratified-sampling lesson works against a real sample frame.
- **`twitch_streams_sample`**: ~32,000 stream snapshots for the same 50
  channels and the same collection window.
- A small set of pedagogical helpers the textbook introduces chapter by
  chapter.

All source data was collected by the package author from public Twitch
IRC and the public Twitch API in November 2018, during the author’s
dissertation research at Michigan State University. That dissertation
was filed with the university as not involving human subjects, with no
IRB protocol. The messages are public chat, recorded without interaction
with any user.

## Install

``` r

# install.packages("remotes")
remotes::install_github("AURA-Lab-SIUE/v2v-r", upgrade = "never")
```

## Quick start

``` r

library(v2v)

# Load the bundled data
chat    <- twitch_chat()
streams <- twitch_streams()

# Convert the bigint-millisecond timestamps
library(dplyr)
chat    <- chat    %>% mutate(ts = clean_dates(date))
streams <- streams %>% mutate(ts = clean_dates(date))

# Asof-join each chat message to the nearest prior stream snapshot
joined <- join_chat_streams(chat, streams)

# Stratified sample for a coding exercise
sample_messages(chat, n_per_channel = 50)

# Compute intercoder reliability: two coding rules applied to the same messages
msgs    <- twitch_chat(channels = "bobross")
coder_a <- grepl("LULW|Pog|OMEGALUL", msgs$message)
coder_b <- grepl("LULW|Pog|OMEGALUL|Kappa", msgs$message)
reliability(coder_a, coder_b, method = "kappa")
```

## Function reference

| Function | Chapter | Purpose |
|----|----|----|
| [`setup()`](https://aura-lab-siue.github.io/v2v-r/reference/setup.md) | 2 | Validate the student toolchain (R packages, Quarto CLI, Git) |
| [`new_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/new_portfolio.md) | 9 | Scaffold a Quarto portfolio project with the canonical folder layout |
| [`twitch_chat()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat.md) | 9 | Load `twitch_chat_sample`, optionally filtered |
| [`twitch_streams()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_streams.md) | 9 | Load `twitch_streams_sample`, optionally filtered |
| [`sample_messages()`](https://aura-lab-siue.github.io/v2v-r/reference/sample_messages.md) | 10 | Stratified random sample by channel. The chapter teaches the dplyr pipeline; kept for earlier work |
| [`reliability()`](https://aura-lab-siue.github.io/v2v-r/reference/reliability.md) | 10 | Cohen’s kappa or Krippendorff’s alpha, with Landis & Koch labels |
| [`clean_dates()`](https://aura-lab-siue.github.io/v2v-r/reference/clean_dates.md) | 11 | Convert bigint-millisecond timestamps to POSIXct. The chapter teaches `as_datetime()`; kept for earlier work |
| [`join_chat_streams()`](https://aura-lab-siue.github.io/v2v-r/reference/join_chat_streams.md) | 11 | Asof-join chat to nearest-prior stream snapshot. The chapter teaches [`left_join()`](https://dplyr.tidyverse.org/reference/mutate-joins.html); kept for earlier work |
| [`twitch_channels()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_channels.md) | 11 | Load the channel lookup table: main game, gaming or not, viewer band |
| [`twitch_viewers_over_time()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_viewers_over_time.md) | 12 | Load six-hour viewer totals by game category |
| [`pretty_table()`](https://aura-lab-siue.github.io/v2v-r/reference/pretty_table.md) | 12 | Print a data frame as a formatted table |
| [`theme_v2v()`](https://aura-lab-siue.github.io/v2v-r/reference/theme_v2v.md), [`scale_color_v2v()`](https://aura-lab-siue.github.io/v2v-r/reference/scale_v2v.md), [`scale_fill_v2v()`](https://aura-lab-siue.github.io/v2v-r/reference/scale_v2v.md) | 12 | Plot theme and colorblind-safe palette |
| [`run_t_test()`](https://aura-lab-siue.github.io/v2v-r/reference/run_t_test.md), [`run_chi_square()`](https://aura-lab-siue.github.io/v2v-r/reference/run_chi_square.md) | 13 | One-line tests that print the statistic, the effect size, and the plain R call. The chapter teaches [`t.test()`](https://rdrr.io/r/stats/t.test.html) and [`chisq.test()`](https://rdrr.io/r/stats/chisq.test.html); kept for earlier work |
| [`deploy_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/deploy_portfolio.md) | 14 | Render the portfolio and publish it to GitHub Pages |

The course hub also uses
[`write_coding_form()`](https://aura-lab-siue.github.io/v2v-r/reference/write_coding_form.md),
[`crosstab()`](https://aura-lab-siue.github.io/v2v-r/reference/crosstab.md),
[`flag_outliers()`](https://aura-lab-siue.github.io/v2v-r/reference/flag_outliers.md),
[`run_anova()`](https://aura-lab-siue.github.io/v2v-r/reference/run_anova.md),
and
[`run_regression()`](https://aura-lab-siue.github.io/v2v-r/reference/run_regression.md).
Every function has a help page: type `?` and its name, such as
[`?run_anova`](https://aura-lab-siue.github.io/v2v-r/reference/run_anova.md).
When R prints an error you do not recognize,
[`?common_errors`](https://aura-lab-siue.github.io/v2v-r/reference/common_errors.md)
lists the frequent ones and their fixes.

## The data in 90 seconds

The `twitch_chat_sample` and `twitch_streams_sample` tibbles are
stratified subsets of a 22-million-row November 2018 dump of public
Twitch IRC chat and concurrent stream metadata. The collection window is
narrow: 2018-11-18 to 2018-11-24, about 5.85 days.

Two data-quality moments drive Chapter 11:

1.  **`chat_log.channel` is prefixed with `#`** (IRC convention);
    `stream_log.channel` is not. In the shipped fixture the prefix has
    been stripped so joins work; recovering the IRC representation is an
    exercise.
2.  **`date` is bigint Unix epoch in milliseconds**, not seconds.
    Without dividing by 1000, students get timestamps in the year
    50,888.
    [`clean_dates()`](https://aura-lab-siue.github.io/v2v-r/reference/clean_dates.md)
    does the divide so the failure mode cannot happen by accident.

## Adapting this for your course

The package is a teaching instrument, and the parts another course would
change are deliberately few:

- **Swap the datasets.** The two shipped tibbles live in `data/`
  (`twitch_chat_sample.rda` and `twitch_streams_sample.rda`), with their
  build scripts in `data-raw/`. They are loaded through the functions in
  `R/loaders.R`
  ([`twitch_chat()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat.md)
  and
  [`twitch_streams()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_streams.md)),
  which filter by channel and draw random subsamples. Replace the `.rda`
  files with your own corpus and keep the loader signatures, and the
  sampling and wrangling exercises keep working.
- **Edit the setup checklist.** `R/setup.R` holds two character vectors,
  `required_pkgs` and `suggested_pkgs`, that
  [`setup()`](https://aura-lab-siue.github.io/v2v-r/reference/setup.md)
  checks, alongside its Quarto CLI and Git checks. Change the lists to
  your course’s toolchain; the printed checklist and the copy-paste
  install instructions follow from them.
- **Keep wrappers inspectable.** Helpers such as
  [`clean_dates()`](https://aura-lab-siue.github.io/v2v-r/reference/clean_dates.md)
  (`R/dates.R`) and
  [`join_chat_streams()`](https://aura-lab-siue.github.io/v2v-r/reference/join_chat_streams.md)
  (`R/join.R`) are thin wrappers over the plain calls they replace, kept
  short so `body(clean_dates)` shows students the real arithmetic. A
  helper you add should be a stepping stone to the plain call, not a
  replacement for learning it.
- **Rename for your course** in `DESCRIPTION` (package name, title, and
  version), update the
  [`library()`](https://rdrr.io/r/base/library.html) calls in your
  course materials, and rebuild with `R CMD check` or
  `devtools::check()`.

## License

Code: MIT (see `LICENSE.md`). Data and documentation: CC BY 4.0 (see
`LICENSE-DATA.md`). The two Twitch datasets are free to use, adapt, and
redistribute with attribution; the underlying messages are public Twitch
content and remain subject to Twitch’s terms.

## Citation

> Leith, A. P. (2026). *Vibes to Variables: A Methods Package for
> Students New to Research, Stats, and Code* (3rd ed.). SIUE AURA Lab.
> <https://aura-lab.siue.edu/v2v/>
