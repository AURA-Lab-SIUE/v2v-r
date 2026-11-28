# Validate the V2V student toolchain

Verifies that the R packages and command-line tools the course expects
are installed and reachable. Run at the end of Chapter 2 to confirm the
install before any code chapters begin. Prints a checklist of green
checks for what is present and red x marks for what is missing, followed
by copy-paste instructions for anything that is not.

## Usage

``` r
setup(course = NULL, quiet = FALSE)
```

## Arguments

- course:

  `NULL` (the default) for the packages every V2V course needs, or
  `"mc451"` or `"mc501"` to add that course's packages.

- quiet:

  If `TRUE`, print nothing and only return the result. Tools such as the
  AURA Lab R Companion use this to read the checks.

## Value

Invisibly returns a logical: `TRUE` if everything required is present,
`FALSE` otherwise. It carries an attribute, `"checks"`, a tibble with
one row per item checked and the columns `item`, `kind` (`"r"`,
`"required"`, `"course"`, `"suggested"`, `"vscode"`, or `"tool"`), `ok`,
`version`, `minimum`, and `detail`, so a tool can read the result
without parsing the printed checklist.

## Details

Checked items:

- R itself, at version 4.1 or later.

- Required packages: the ones installed alongside `v2v` (`cli`, `dplyr`,
  `ggplot2`, `irr`, `knitr`, `rlang`, `tibble`, `usethis`), plus the
  course packages every script loads or every render needs: `tidyverse`,
  `rmarkdown` (Quarto renders R chunks through it), and `remotes` (it
  reinstalls `v2v`). `dplyr` must be 1.1.0 or later, because
  [`join_chat_streams()`](https://aura-lab-siue.github.io/v2v-r/reference/join_chat_streams.md)
  uses
  [`join_by()`](https://dplyr.tidyverse.org/reference/join_by.html).

- Course packages for the course named in `course`: `janitor` for both
  courses, and for MC 501 also `effectsize`, `lm.beta`, `pwr`, and
  `renv`.

- Suggested package: `quarto`, the R wrapper used by
  [`deploy_portfolio()`](https://aura-lab-siue.github.io/v2v-r/reference/deploy_portfolio.md).

- VS Code packages: `languageserver` (code completion and help) and
  `httpgd` (plots in a VS Code panel), which the R extension for VS Code
  uses. They are reported, and installed by the fix line, but a missing
  one does not fail the check, so a student working outside VS Code
  still passes. On R 4.6 or later a note says the R extension for VS
  Code must be 3.0.0 or newer: earlier versions never connect to R 4.6,
  so its Workspace panel stays empty.

- Quarto CLI, found on the `PATH` or through
  [`quarto::quarto_path()`](https://quarto-dev.github.io/quarto-r/reference/quarto_path.html).

- Git on `PATH` (via `Sys.which("git")`).

The Quarto CLI and the `quarto` R package are two different things. The
CLI is the program that renders `.qmd` files, downloaded from
<https://quarto.org>; the R package is a thin wrapper that calls it.
`install.packages("quarto")` installs the wrapper and does **not**
install the CLI, so this check reports them on separate lines.

## Examples

``` r
if (FALSE) { # \dontrun{
library(v2v)
setup()
setup(course = "mc501")

# The checks as a table
attr(setup(quiet = TRUE), "checks")
} # }
```
