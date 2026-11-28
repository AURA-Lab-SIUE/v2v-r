# Accessible continuous fill and colour scales for V2V figures

Wrappers around ggplot2's viridis scales, which are perceptually uniform
and colourblind-safe for continuous data. Use for heatmaps, density, and
any quantity mapped to colour.

## Usage

``` r
scale_fill_v2v_c(...)

scale_colour_v2v_c(...)

scale_color_v2v_c(...)
```

## Arguments

- ...:

  Passed to
  [`ggplot2::scale_fill_viridis_c()`](https://ggplot2.tidyverse.org/reference/scale_viridis.html)
  /
  [`ggplot2::scale_colour_viridis_c()`](https://ggplot2.tidyverse.org/reference/scale_viridis.html).

## Value

A ggplot2 scale, added to a plot with `+`.

## Examples

``` r
library(ggplot2)
ggplot(faithfuld, aes(waiting, eruptions, fill = density)) +
  geom_raster() +
  scale_fill_v2v_c()
```
