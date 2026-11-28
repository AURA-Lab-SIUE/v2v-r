# V2V accessible colour palette

A colourblind-safe qualitative palette for V2V figures, based on the
Okabe-Ito set (Okabe & Ito, 2008). The eight hues remain distinguishable
under deuteranopia, protanopia, and tritanopia, which is why they are
the recommended default for accessible categorical data visualisation.

## Usage

``` r
v2v_colours
```

## Format

A named character vector of eight hex colours.

## Source

Okabe, M., & Ito, K. (2008). Color Universal Design (CUD).

## Details

Colour alone is never a sufficient encoding for accessibility (WCAG 2.1
SC 1.4.1, Use of Colour). Pair these scales with a second channel where
the distinction carries meaning: direct labels, facets, shape
(`aes(shape=)`), or linetype. For filled areas (bars, boxes), add a thin
dark outline (`colour = "grey20"`) so adjacent fills meet the 3:1
non-text contrast guidance (WCAG 2.1 SC 1.4.11) against each other and
the background.

The eight hues are ordered contrast-first: the first four (blue,
vermillion, bluish green, reddish purple) each clear a 3:1 contrast
ratio against white, so a typical figure with four or fewer categories
meets the non-text contrast guidance on fill alone. The remaining four
are lower contrast against white and rely on the outline convention
above.

## Examples

``` r
scales::show_col(v2v_colours)
```
