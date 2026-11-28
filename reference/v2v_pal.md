# Discrete V2V colour palette generator

Returns a function that produces `n` colourblind-safe colours from
[v2v_colours](https://aura-lab-siue.github.io/v2v-r/reference/v2v_colours.md),
for use in custom scales. Errors if more than eight categories are
requested, because beyond eight distinct hues colour ceases to be a
reliable accessible encoding; use faceting or direct labels instead.

## Usage

``` r
v2v_pal()
```

## Value

A function of one argument `n` returning a character vector of hex
colours.

## Examples

``` r
v2v_pal()(3)
#> [1] "#0072B2" "#D55E00" "#009E73"
```
