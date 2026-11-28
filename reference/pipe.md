# Pipe operator

Re-exported from dplyr (originally magrittr) so that
[`library(v2v)`](https://aura-lab-siue.github.io/v2v-r/) gives students
the tidyverse pipe without a separate library call.

## Usage

``` r
lhs %>% rhs
```

## Arguments

- lhs:

  A value or the magrittr placeholder.

- rhs:

  A function call using the magrittr semantics.

## Value

The result of calling `rhs(lhs)`.
