# Accessible discrete colour and fill scales for V2V figures

Drop-in ggplot2 scales that apply the colourblind-safe
[v2v_colours](https://aura-lab-siue.github.io/v2v-r/reference/v2v_colours.md)
palette. Use `scale_colour_v2v()` / `scale_color_v2v()` for line, point,
and text colour; `scale_fill_v2v()` for bar, area, and box fill.

## Usage

``` r
scale_colour_v2v(...)

scale_color_v2v(...)

scale_fill_v2v(...)
```

## Arguments

- ...:

  Passed to
  [`ggplot2::discrete_scale()`](https://ggplot2.tidyverse.org/reference/discrete_scale.html).

## Value

A ggplot2 scale, added to a plot with `+`.

## Examples

``` r
library(ggplot2)
ggplot(mtcars, aes(factor(cyl), fill = factor(cyl))) +
  geom_bar(colour = "grey20") +
  scale_fill_v2v() +
  theme_v2v()
```
