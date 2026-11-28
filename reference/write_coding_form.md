# Write a coding form, once

Saves the messages you will hand-code as a CSV with three columns, `id`,
`channel`, and `message`, so you can add your code columns in a
spreadsheet or in the R Companion's data viewer. The file is written
only if it does not exist yet: re-running or rendering a worksheet never
wipes out codes you have typed. The folder is created if it is missing.

## Usage

``` r
write_coding_form(sample, path = "data/coding-form.csv")
```

## Arguments

- sample:

  A tibble of messages, typically the output of
  [`sample_messages()`](https://aura-lab-siue.github.io/v2v-r/reference/sample_messages.md).
  It must have `id`, `channel`, and `message` columns.

- path:

  Where to write the form. Default `"data/coding-form.csv"`.

## Value

The path, invisibly. Prints one line saying whether the file was written
or left alone.

## Details

The same step without v2v is
`write_csv(select(sample, id, channel, message), path)`, guarded by
[`file.exists()`](https://rdrr.io/r/base/files.html).

## Examples

``` r
if (FALSE) { # \dontrun{
coding_sample <- twitch_chat(channels = c("bobross", "giantwaffle")) %>%
  sample_messages(n_per_channel = 15)

write_coding_form(coding_sample)
} # }
```
