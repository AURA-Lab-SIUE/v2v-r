# Scaffold a new V2V White Paper project

Creates the project structure the White Paper is graded against: the
IMRaD sections as separate `.qmd` files, an abstract, a reflection, a
references stub, plus the working directories that feed them (weekly
journals, the codebook, a data tree with `data/raw/` gitignored, and a
figures directory). Also writes a `_quarto.yml` configured as a Quarto
Book. Wraps
[`usethis::create_project()`](https://usethis.r-lib.org/reference/create_package.html)
so the project is also an RStudio-recognized project.

## Usage

``` r
new_portfolio(path = "v2v-whitepaper", open = FALSE)
```

## Arguments

- path:

  Path at which to create the project. Defaults to `"v2v-whitepaper"` in
  the current working directory.

- open:

  Logical. If `TRUE` (default `FALSE` here, override of
  [`usethis::create_project()`](https://usethis.r-lib.org/reference/create_package.html)
  default), open the new project in RStudio.

## Value

Invisibly returns the path created.

## Details

This is the function students run once, at the start of MC 451 or MC
501, to start the project that accumulates their journals, codebook, and
White Paper over the semester. Every file it creates is referenced by
`_quarto.yml`, so `quarto render` succeeds on a freshly scaffolded
project before a single word has been written.

## Examples

``` r
if (FALSE) { # \dontrun{
library(v2v)
new_portfolio("~/Documents/mc451-whitepaper")
} # }
```
