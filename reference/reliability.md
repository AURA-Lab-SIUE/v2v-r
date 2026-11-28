# Compute intercoder reliability between two coders

Wraps [`irr::kappa2()`](https://rdrr.io/pkg/irr/man/kappa2.html)
(Cohen's kappa, for two coders and nominal codes) and
[`irr::kripp.alpha()`](https://rdrr.io/pkg/irr/man/kripp.alpha.html)
(Krippendorff's alpha, which extends to more than two coders and to
ordinal/interval/ratio codes). Returns a list with the chosen statistic
and a Landis & Koch (1977) interpretation label so students can read the
result without consulting a separate reference table.

## Usage

``` r
reliability(coder_a, coder_b, method = c("kappa", "alpha"))
```

## Arguments

- coder_a:

  Vector of codes from the first coder.

- coder_b:

  Vector of codes from the second coder. Same length and levels as
  `coder_a`.

- method:

  One of `"kappa"` (default, Cohen's) or `"alpha"` (Krippendorff's, for
  any level of measurement).

## Value

A list of class `v2v_reliability` with elements `statistic` (the numeric
value), `method` (the method name), `interpretation` (Landis & Koch
label), `n` (items coded by both), `agreement` (the share of those items
with the same code), and `raw` (the full underlying object from `irr`
for further inspection).

## Details

Landis & Koch benchmarks: `< 0.20` = slight, `0.21-0.40` = fair,
`0.41-0.60` = moderate, `0.61-0.80` = substantial, `0.81-1.00` = almost
perfect. The V2V graduate threshold is `>= 0.70`; values below that mean
the codebook needs revision, not that the coders need to work harder.

The result prints as a short report: the number of items, the share on
which the two coders agreed, the statistic and its label, and the `irr`
call that computes the same number, which is the call to use once the
course is over.

## Examples

``` r
library(v2v)

# Synthetic example: two coders mostly agree on whether messages contain emotes
msgs <- twitch_chat(channels = "bobross", n = 50)
coder_a <- grepl("LULW|Pog|OMEGALUL", msgs$message)
coder_b <- grepl("LULW|Pog|OMEGALUL|Kappa", msgs$message) # slightly different rule

reliability(coder_a, coder_b, method = "kappa")
#> Reliability: Cohen's kappa
#> 
#>   Items coded          50
#>   Observed agreement   0.96
#>   Cohen's kappa        0.485  (moderate (Landis & Koch 1977))
#> 
#>   The same number, without v2v: irr::kappa2(data.frame(pass_1, pass_2))
```
