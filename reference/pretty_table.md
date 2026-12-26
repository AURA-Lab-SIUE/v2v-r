# Format a data frame as a tidy HTML/PDF table

A thin wrapper around
[`knitr::kable()`](https://rdrr.io/pkg/knitr/man/kable.html) that
applies consistent styling for the V2V Quarto book. Accepts a data frame
or tibble (typically the output of a
[`dplyr::summarise()`](https://dplyr.tidyverse.org/reference/summarise.html)
chain) and returns a formatted table that renders correctly in both the
HTML and PDF profiles.

## Usage

``` r
pretty_table(x, caption = NULL, digits = 2, ...)
```

## Arguments

- x:

  A data frame or tibble.

- caption:

  Optional table caption string. Default `NULL` (no caption).

- digits:

  Number of decimal places for numeric columns. Default `2`.

- ...:

  Additional arguments passed to
  [`knitr::kable()`](https://rdrr.io/pkg/knitr/man/kable.html).

## Value

A `knitr_kable` object, rendered as a table in Quarto.

## Examples

``` r
library(dplyr)
mtcars %>%
  group_by(cyl) %>%
  summarise(mean_mpg = mean(mpg), n = n()) %>%
  pretty_table(caption = "Miles per gallon by cylinder count")
#> <table>
#> <caption>Miles per gallon by cylinder count</caption>
#>  <thead>
#>   <tr>
#>    <th scope="col" style="text-align:right;"> cyl </th>
#>    <th scope="col" style="text-align:right;"> mean_mpg </th>
#>    <th scope="col" style="text-align:right;"> n </th>
#>   </tr>
#>  </thead>
#> <tbody>
#>   <tr>
#>    <td style="text-align:right;"> 4 </td>
#>    <td style="text-align:right;"> 26.66 </td>
#>    <td style="text-align:right;"> 11 </td>
#>   </tr>
#>   <tr>
#>    <td style="text-align:right;"> 6 </td>
#>    <td style="text-align:right;"> 19.74 </td>
#>    <td style="text-align:right;"> 7 </td>
#>   </tr>
#>   <tr>
#>    <td style="text-align:right;"> 8 </td>
#>    <td style="text-align:right;"> 15.10 </td>
#>    <td style="text-align:right;"> 14 </td>
#>   </tr>
#> </tbody>
#> </table>
```
