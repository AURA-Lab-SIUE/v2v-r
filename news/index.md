# Changelog

## v2v (development version)

- [`theme_v2v()`](https://aura-lab-siue.github.io/v2v-r/reference/theme_v2v.md)
  leaves room around the panel names that
  [`facet_wrap()`](https://ggplot2.tidyverse.org/reference/facet_wrap.html)
  prints. The bottom of letters such as g and y was cut off.

## v2v 1.0.0

The first stable release, matched to the 3rd edition of *Vibes to
Variables*. The functions and data are those of 0.3.9, with one message
added; every call returns what it did.

- [`twitch_channels()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_channels.md)
  prints the dplyr steps behind `main_game` and `is_gaming`, with the
  list of non-gaming categories, the first time you call it. Chapter 11
  says it does, and it did not.
- `citation("v2v")` returns the package and the book, and `CITATION.cff`
  gives GitHub the same entries.
- [`?v2v`](https://aura-lab-siue.github.io/v2v-r/reference/v2v-package.md)
  names the book by its published title, links the book’s data
  dictionary (it pointed at a vignette that does not exist), and lists
  the Chapter 11 to 14 helpers.
- [`theme_v2v()`](https://aura-lab-siue.github.io/v2v-r/reference/theme_v2v.md)
  works when ggplot2 is installed but not loaded with
  [`library()`](https://rdrr.io/r/base/library.html). It stopped with
  `could not find function "%+replace%"`.
- The help pages for
  [`sample_messages()`](https://aura-lab-siue.github.io/v2v-r/reference/sample_messages.md),
  [`clean_dates()`](https://aura-lab-siue.github.io/v2v-r/reference/clean_dates.md),
  [`join_chat_streams()`](https://aura-lab-siue.github.io/v2v-r/reference/join_chat_streams.md),
  [`run_t_test()`](https://aura-lab-siue.github.io/v2v-r/reference/run_t_test.md),
  and
  [`run_chi_square()`](https://aura-lab-siue.github.io/v2v-r/reference/run_chi_square.md)
  say what the book says: the chapters teach the plain calls, and these
  stay for earlier work.
- The README quick start runs from top to bottom. Its last line used two
  coders’ labels that were never defined. The function table now covers
  every function the book teaches, by chapter.
- [`?twitch_chat_sample`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat_sample.md)
  no longer points at a file that is not in the package.

## v2v 0.3.9

Owner 2026-11-03 (q-20261103-0005 = A): the statistics blocks students
read are also under the novice ceiling, so each test is one line, and
the helper prints the plain-R equivalent.

- `run_anova(data, value, group)` and
  `run_regression(data, outcome, predictor)` join
  [`run_t_test()`](https://aura-lab-siue.github.io/v2v-r/reference/run_t_test.md)
  and
  [`run_chi_square()`](https://aura-lab-siue.github.io/v2v-r/reference/run_chi_square.md):
  F, df, p, eta and omega squared, Welch’s F, and Tukey’s pairs for the
  ANOVA; slope, intercept, standardized slope, R-squared, and the F-test
  for the regression. Both print the
  [`aov()`](https://rdrr.io/r/stats/aov.html) /
  [`lm()`](https://rdrr.io/r/stats/lm.html) lines they wrap.
  [`run_regression()`](https://aura-lab-siue.github.io/v2v-r/reference/run_regression.md)
  codes a TRUE/FALSE or two-level predictor as 0 and 1, so the slope is
  the gap between the groups (the t-test written as a line, Chapter 13).
- [`run_chi_square()`](https://aura-lab-siue.github.io/v2v-r/reference/run_chi_square.md)
  now also prints the expected counts and the standardized residuals,
  the two checks MC 501 used to pull out with `pluck()`.
- `crosstab(data, row, col)` prints the counts grid and the row-share
  grid that
  [`count()`](https://dplyr.tidyverse.org/reference/count.html) plus
  `pivot_wider()` built by hand.
- `flag_outliers(data, value, group)` returns the rows beyond the 1.5
  IQR whiskers.
- [`twitch_viewers_over_time()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_viewers_over_time.md)
  returns the six-hour viewer totals by game category that the Chapter
  12 line chart draws (built by `data-raw/build_viewers.R`).

## v2v 0.3.8

Owner 2026-11-03: student-facing R in MC 451 and MC 501 stays at one
function or a short tidyverse pipe. Two helpers take the long-form
wrangling out of the Data Wrangling worksheet.

- [`twitch_channels()`](https://aura-lab-siue.github.io/v2v-r/reference/twitch_channels.md)
  returns the channel lookup table (one row per channel: `main_game`,
  `is_gaming`, `channel_type`, `median_viewers`, `viewer_band`), so
  labeling the channels is one
  [`left_join()`](https://dplyr.tidyverse.org/reference/mutate-joins.html).
  The help page states the non-gaming category list and the 5,000 and
  20,000 viewer cutoffs, and `data-raw/build_channels.R` shows the dplyr
  pipeline that builds it. The shipped data gains
  `twitch_channels_sample`.
- [`write_coding_form()`](https://aura-lab-siue.github.io/v2v-r/reference/write_coding_form.md)
  writes the thirty messages to code as a three-column CSV, creates the
  `data` folder if needed, and never overwrites a form that already
  exists, so rendering the worksheet cannot wipe out typed codes. It
  replaces a [`dir.create()`](https://rdrr.io/r/base/files2.html) plus
  `if (!file.exists())` block in the worksheet.
- readr joins Imports (for
  [`write_coding_form()`](https://aura-lab-siue.github.io/v2v-r/reference/write_coding_form.md)).

## v2v 0.3.7

Released with the AURA Lab R Companion 0.6.0 (labor \#rgui, 2026-10-31).

- [`deploy_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/deploy_portfolio.md):
  when publishing fails, the “Publishing to GitHub Pages” step now ends
  with a cross. It ended with a green tick right after “Publish
  failed:”, because the step was closed from inside a helper function
  that could not see it.
- [`deploy_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/deploy_portfolio.md):
  the `_quarto.yml` check says “found” (it checks that the file is
  there, not that it is valid), and when the file is missing it names
  the folder that holds your project instead of saying “project root”.
- [`deploy_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/deploy_portfolio.md)
  checks for the quarto R package before rendering and says how to
  install it. Without it, the render failed with “there is no package
  called ‘quarto’”.
- [`run_chi_square()`](https://aura-lab-siue.github.io/v2v-r/reference/run_chi_square.md)
  lines up every value in one column. “Smallest expected count” was one
  character wider than the label column, so its value sat out of line
  with the rows above it.

## v2v 0.3.6

- [`deploy_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/deploy_portfolio.md)
  publishes to GitHub Pages. It called
  [`quarto::quarto_publish_site()`](https://quarto-dev.github.io/quarto-r/reference/quarto_publish_doc.html),
  which publishes to Posit Connect through rsconnect and has no GitHub
  Pages route, so every deploy ended in `Publish failed:` with an empty
  message. It now runs `quarto publish gh-pages` from inside the
  project.
- On the first deploy,
  [`deploy_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/deploy_portfolio.md)
  creates an empty `gh-pages` branch on the `origin` remote before
  publishing, because `quarto publish` will not create one without
  asking. It does this without touching the working folder or switching
  branches. A project with no `origin` remote stops with a message
  saying so.
- The uncommitted-changes check covers the project folder only and skips
  its rendered output folder (`output-dir` in `_quarto.yml`, `docs` by
  default). Every render rewrites that folder, so the check had failed
  on every deploy after the first, and an unsaved file elsewhere in the
  course workspace no longer blocks a deploy.
- A failed render or publish now prints the actual error. A render that
  fails for lack of a TeX installation names the fix,
  `quarto install tinytex`.

## v2v 0.3.5

Released with the AURA Lab R Companion 0.5.3 (labor \#rgui, 2026-10-22).

- [`setup()`](https://aura-lab-siue.github.io/v2v-r/reference/setup.md)
  has a **VS Code** section: it reports `languageserver` (code
  completion and help) and `httpgd` (plots in a VS Code panel), which
  the R extension for VS Code uses, and adds any missing one to the
  install line it prints. A missing one does not fail the check, so a
  student working from plain R still passes. On R 4.6 or later it also
  notes that VS Code’s R extension must be 3.0.0 or newer, because
  earlier versions never connect to R 4.6 and leave the Workspace panel
  empty. The `"checks"` table gains the kind `"vscode"`.
- [`?common_errors`](https://aura-lab-siue.github.io/v2v-r/reference/common_errors.md)
  gains three sections: `R: (not attached)` or
  `Connection to server got closed` in VS Code, the stray `[200~` and
  `[201~` characters, and `file is in use` or
  `cannot remove prior installation` on Windows. Each names the R
  Companion’s one-click fix first and the manual steps second.

## v2v 0.3.4

- Corrected a stale GitHub path in the 0.3.0 release note: the reinstall
  command cited `aura-lab/v2v-r`, which does not resolve. Every install
  line in the package now names the canonical `AURA-Lab-SIUE/v2v-r`. The
  [`?v2v::common_errors`](https://aura-lab-siue.github.io/v2v-r/reference/common_errors.md)
  reinstall advice already names it; this fixes the one remaining wrong
  reference.

## v2v 0.3.3

Released for the AURA Lab R Companion (labor \#rgui, 2026-10-19).

- [`setup()`](https://aura-lab-siue.github.io/v2v-r/reference/setup.md)
  now checks R 4.1 or later, the `tidyverse`, `rmarkdown`, and
  `remotes`, and `dplyr` 1.1.0 or later, so it can no longer report
  “Everything the course needs is installed” on a machine without the
  tidyverse. `setup(course = "mc451")` and `setup(course = "mc501")` add
  each course’s packages. The result carries a `"checks"` table, and
  `setup(quiet = TRUE)` returns it without printing, so a tool can read
  the result instead of parsing the checklist.
- [`reliability()`](https://aura-lab-siue.github.io/v2v-r/reference/reliability.md)
  prints a short report (items, observed agreement, the statistic, its
  label, and the `irr` call that computes the same number) instead of a
  raw list, and returns `n` and `agreement` as well. Krippendorff’s
  alpha no longer warns “NAs introduced by coercion” on text codes; the
  value is unchanged.
- [`run_t_test()`](https://aura-lab-siue.github.io/v2v-r/reference/run_t_test.md)
  prints each group’s n, mean, and SD, and
  [`run_chi_square()`](https://aura-lab-siue.github.io/v2v-r/reference/run_chi_square.md)
  prints the smallest expected count, both with their columns aligned
  again. Both print the plain R call that runs the same test, and report
  an exact p-value (`= .040`, `< .001`) where they used to print
  `< .01`. The returned lists gain `n_a`, `n_b`, `sd_a`, `sd_b`,
  `levels`, `n`, and `min_expected`; no element was removed or renamed.
- [`join_chat_streams()`](https://aura-lab-siue.github.io/v2v-r/reference/join_chat_streams.md)
  keeps the chat’s `ts` column as `ts` and adds the matched snapshot’s
  time as `snapshot_ts`. In 0.3.2 the two came back as `ts.x` and
  `ts.y`, so code after the join that used `ts` found
  [`stats::ts()`](https://rdrr.io/r/stats/ts.html) and failed.
- [`join_chat_streams()`](https://aura-lab-siue.github.io/v2v-r/reference/join_chat_streams.md)
  and
  [`clean_dates()`](https://aura-lab-siue.github.io/v2v-r/reference/clean_dates.md)
  name the plain dplyr or lubridate call they stand for, once per
  session (`options(v2v.show_equivalent = FALSE)` turns it off).
- [`?common_errors`](https://aura-lab-siue.github.io/v2v-r/reference/common_errors.md):
  the Quarto section no longer repeats the diagnosis that 0.3.1 fixed,
  and the reinstall advice names the working command.
- DESCRIPTION: the author ORCID is corrected to 0000-0003-1310-6763 (the
  old one failed R’s checksum and warned on every install).

## v2v 0.3.2

The package code is now licensed under MIT (`LICENSE.md`); the two
bundled Twitch datasets and the documentation stay under CC BY 4.0
(`LICENSE-DATA.md`). Nothing else changed.

[`new_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/new_portfolio.md)
no longer overwrites a project in use. Run a second time on the same
folder, it used to replace the codebook and every White Paper section
with blank stubs, without a warning. It now stops and says the project
already exists.

[`new_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/new_portfolio.md)
also works from inside the course workspace. The workspace is a git
repository, so the scaffold used to stop and ask whether to create a
project inside another one. That nesting is the intended layout, so it
no longer asks.

## v2v 0.3.0

[`new_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/new_portfolio.md)
now scaffolds the white paper the Fall 2026 syllabi actually assign. The
0.2.0 scaffold was left over from an earlier course design: it created a
“feature article” report, and its `_quarto.yml` listed four chapter
files the function never wrote, so a student’s first `quarto render`
failed.

The new scaffold is IMRaD, and every file named in `_quarto.yml` exists:

``` R
index.qmd            abstract
01-introduction.qmd  02-methods.qmd  03-results.qmd
04-discussion.qmd    05-reflection.qmd
references.qmd       references.bib
journals/week-01.qmd codebook/codebook.qmd
data/raw/  data/derived/  figures/
```

**If you scaffolded a portfolio before this release**, your folder does
not match the white paper rubric. Scaffold a fresh one and move your
writing into it rather than renaming files in place.

Reinstall with:

``` R
remotes::install_github("AURA-Lab-SIUE/v2v-r")
```

## v2v 0.2.0

Twitch chat and stream sample data; sampling, reliability and timestamp
helpers; the original portfolio scaffold.
