#' v2v: Companion Package for 'From Vibes to Variables'
#'
#' The `v2v` package ships the Twitch dataset used throughout the open
#' textbook *Vibes to Variables: A Methods Package for Students New to
#' Research, Stats, and Code* and a small set of pedagogical helpers that the book
#' introduces chapter by chapter.
#'
#' @section Bundled data:
#' [twitch_chat_sample] and [twitch_streams_sample] are the canonical
#' shipped datasets. They are stratified subsets of a 22-million-row
#' November 2018 dump of public Twitch IRC chat and concurrent stream
#' metadata. The book's data dictionary has the full schema and provenance:
#' <https://aura-lab.siue.edu/v2v/appendices/data-dictionary.html>.
#'
#' @section Pedagogical helpers:
#'  - [setup()] validates the student toolchain (Chapter 2)
#'  - [new_portfolio()] scaffolds a portfolio project (Chapter 9)
#'  - [twitch_chat()] / [twitch_streams()] load the bundled data (Chapter 9)
#'  - [sample_messages()] draws a stratified sample by channel (kept for earlier work)
#'  - [reliability()] wraps Cohen's kappa and Krippendorff's alpha (Chapter 10)
#'  - [clean_dates()] converts the bigint millisecond timestamps to POSIXct (kept for earlier work)
#'  - [join_chat_streams()] asof-joins chat to stream snapshots (kept for earlier work)
#'  - [twitch_channels()] loads the channel lookup table (Chapter 11)
#'  - [twitch_viewers_over_time()] loads six-hour viewer totals (Chapter 12)
#'  - [pretty_table()] and [theme_v2v()] format tables and plots (Chapter 12)
#'  - [run_t_test()] and [run_chi_square()] run the two tests (kept for earlier work)
#'  - [deploy_portfolio()] publishes the project to GitHub Pages (Chapter 14)
#'
#' @section Citation:
#' Leith, A. P. (2026). *Vibes to Variables: A Methods Package for Students
#' New to Research, Stats, and Code* (3rd ed.). SIUE AURA Lab.
#' <https://aura-lab.siue.edu/v2v/>
#'
#' @keywords internal
"_PACKAGE"

## usethis namespace: start
#' @importFrom rlang .data
## usethis namespace: end
NULL
