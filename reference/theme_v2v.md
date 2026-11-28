# V2V ggplot2 theme

Applies a consistent publication-ready visual style to a ggplot2 figure.
Designed for the V2V Quarto book: minimal chrome, readable axis labels,
and no distracting gridlines.

## Usage

``` r
theme_v2v(base_size = 12, base_family = "")
```

## Arguments

- base_size:

  Base font size in points. Default is 12.

- base_family:

  Base font family. Default is `""` (device default).

## Value

A
[`ggplot2::theme()`](https://ggplot2.tidyverse.org/reference/theme.html)
object.

## Examples

``` r
library(ggplot2)
ggplot(mtcars, aes(x = wt, y = mpg)) +
  geom_point() +
  theme_v2v()

```
