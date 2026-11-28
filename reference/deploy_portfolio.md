# Deploy a student portfolio to GitHub Pages

Runs a pre-flight checklist before publishing: verifies that the `renv`
library is synchronized, that there are no uncommitted changes in the
project folder, that a `_quarto.yml` file exists in the project root,
and (when rendering) that the quarto R package is installed. If all
checks pass, the function renders the Quarto project and publishes it to
GitHub Pages with the Quarto command line tool
(`quarto publish gh-pages`).

## Usage

``` r
deploy_portfolio(path = ".", render = TRUE, ask = interactive())
```

## Arguments

- path:

  Path to the Quarto project root. Defaults to the current working
  directory.

- render:

  Logical. If `TRUE` (default), run `quarto render` before publishing.
  Set to `FALSE` to publish a previously rendered site without
  re-rendering.

- ask:

  Logical. If `TRUE` (default in interactive sessions), prompt for
  confirmation before publishing. Set to `FALSE` for non-interactive
  use.

## Value

Invisibly returns `TRUE` if the deploy succeeded, `FALSE` if a
pre-flight check failed (no error is thrown; the specific failure is
reported to the console).

## Details

This function is designed to be called from the root of a student Quarto
portfolio project (the directory that contains `_quarto.yml`), or with
`path` pointing at it. The project may sit inside a larger git
repository, such as the course workspace: the site is published to the
`gh-pages` branch of that repository's `origin` remote.

The uncommitted-changes check covers the project folder only, and skips
the rendered output folder (`output-dir` in `_quarto.yml`, `docs` by
default), because every render rewrites it.

On the first publish the `origin` remote has no `gh-pages` branch, and
`quarto publish` will not create one without asking. This function
creates an empty one first, without touching the files in the working
folder.

## Examples

``` r
if (FALSE) { # \dontrun{
# From your portfolio project root:
v2v::deploy_portfolio()
} # }
```
