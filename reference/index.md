# Package index

## Setup

Check that R, Quarto, and the course packages are ready.

- [`setup()`](https://aura-lab-siue.github.io/v2v-r/reference/setup.md)
  : Validate the V2V student toolchain

## Data

Load the Twitch corpus, draw a sample, and get it ready to code.

- [`twitch_chat()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat.md)
  : Load Twitch chat messages
- [`twitch_streams()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_streams.md)
  : Load Twitch stream snapshots
- [`twitch_channels()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_channels.md)
  : Load the channel lookup table
- [`twitch_viewers_over_time()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_viewers_over_time.md)
  : Concurrent viewers over time, by game category
- [`sample_messages()`](https://aura-lab-siue.github.io/v2v-r/reference/sample_messages.md)
  : Draw a stratified sample of chat messages by channel
- [`clean_dates()`](https://aura-lab-siue.github.io/v2v-r/reference/clean_dates.md)
  : Convert Twitch millisecond timestamps to POSIXct
- [`join_chat_streams()`](https://aura-lab-siue.github.io/v2v-r/reference/join_chat_streams.md)
  : Join chat messages to the nearest-prior stream snapshot
- [`flag_outliers()`](https://aura-lab-siue.github.io/v2v-r/reference/flag_outliers.md)
  : Flag the outliers in a number, by group
- [`write_coding_form()`](https://aura-lab-siue.github.io/v2v-r/reference/write_coding_form.md)
  : Write a coding form, once

## Datasets

The small sample tables that ship inside the package.

- [`twitch_chat_sample`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat_sample.md)
  : Twitch chat-message sample
- [`twitch_streams_sample`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_streams_sample.md)
  : Twitch stream-snapshot sample
- [`twitch_channels_sample`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_channels_sample.md)
  : Twitch channel lookup table
- [`twitch_viewers_sample`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_viewers_sample.md)
  : Concurrent viewers by six-hour block and game category

## Reliability

- [`reliability()`](https://aura-lab-siue.github.io/v2v-r/reference/reliability.md)
  : Compute intercoder reliability between two coders

## Tests

One-line statistical tests and tables.

- [`crosstab()`](https://aura-lab-siue.github.io/v2v-r/reference/crosstab.md)
  : Cross-tabulate two categories
- [`run_t_test()`](https://aura-lab-siue.github.io/v2v-r/reference/run_t_test.md)
  : Welch two-sample t-test with Cohen's d
- [`run_chi_square()`](https://aura-lab-siue.github.io/v2v-r/reference/run_chi_square.md)
  : Chi-square test of independence with Cramer's V
- [`run_anova()`](https://aura-lab-siue.github.io/v2v-r/reference/run_anova.md)
  : One-way ANOVA with eta squared
- [`run_regression()`](https://aura-lab-siue.github.io/v2v-r/reference/run_regression.md)
  : Linear regression with one predictor

## Portfolio

Make and publish the White Paper project.

- [`new_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/new_portfolio.md)
  : Scaffold a new V2V White Paper project
- [`deploy_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/deploy_portfolio.md)
  : Deploy a student portfolio to GitHub Pages

## Presentation

Tables, the plot theme, and the course colors.

- [`pretty_table()`](https://aura-lab-siue.github.io/v2v-r/reference/pretty_table.md)
  : Format a data frame as a tidy HTML/PDF table
- [`theme_v2v()`](https://aura-lab-siue.github.io/v2v-r/reference/theme_v2v.md)
  : V2V ggplot2 theme
- [`scale_colour_v2v()`](https://aura-lab-siue.github.io/v2v-r/reference/scale_v2v.md)
  [`scale_color_v2v()`](https://aura-lab-siue.github.io/v2v-r/reference/scale_v2v.md)
  [`scale_fill_v2v()`](https://aura-lab-siue.github.io/v2v-r/reference/scale_v2v.md)
  : Accessible discrete colour and fill scales for V2V figures
- [`scale_fill_v2v_c()`](https://aura-lab-siue.github.io/v2v-r/reference/scale_v2v_continuous.md)
  [`scale_colour_v2v_c()`](https://aura-lab-siue.github.io/v2v-r/reference/scale_v2v_continuous.md)
  [`scale_color_v2v_c()`](https://aura-lab-siue.github.io/v2v-r/reference/scale_v2v_continuous.md)
  : Accessible continuous fill and colour scales for V2V figures
- [`v2v_pal()`](https://aura-lab-siue.github.io/v2v-r/reference/v2v_pal.md)
  : Discrete V2V colour palette generator
- [`v2v_colours`](https://aura-lab-siue.github.io/v2v-r/reference/v2v_colours.md)
  : V2V accessible colour palette

## Common errors

What an R error message means and what to do next.

- [`common_errors`](https://aura-lab-siue.github.io/v2v-r/reference/common_errors.md)
  : Common errors and their fixes

## Other

- [`` `%>%` ``](https://aura-lab-siue.github.io/v2v-r/reference/pipe.md)
  : Pipe operator
- [`v2v`](https://aura-lab-siue.github.io/v2v-r/reference/v2v-package.md)
  [`v2v-package`](https://aura-lab-siue.github.io/v2v-r/reference/v2v-package.md)
  : v2v: Companion Package for 'From Vibes to Variables'
