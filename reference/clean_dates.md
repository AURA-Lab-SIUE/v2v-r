# Convert Twitch millisecond timestamps to POSIXct

The `date` column in both
[twitch_chat_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_chat_sample.md)
and
[twitch_streams_sample](https://aura-lab-siue.github.io/v2v-r/reference/twitch_streams_sample.md)
is stored as bigint Unix epoch in **milliseconds**, not seconds. A naive
`as.POSIXct(date, origin = "1970-01-01")` produces timestamps in the
year 50,888 and visibly nonsensical plots. This wrapper performs the
divide-by-1000 step alongside the conversion so the failure mode cannot
happen by accident.

## Usage

``` r
clean_dates(x, tz = "UTC")
```

## Arguments

- x:

  Numeric vector of Unix-epoch values in milliseconds.

- tz:

  Time zone for the returned POSIXct. Defaults to `"UTC"` because the
  source data is timezone-naive UTC. Pass `"America/Chicago"` (or
  another Olson name) to convert.

## Value

A POSIXct vector the same length as `x`.

## Details

Chapter 11 teaches this conversion with lubridate's `as_datetime()`;
this function stays for work already written with it. See
`body(clean_dates)`. The first call in a session also prints the
tidyverse call that does the same thing,
`lubridate::as_datetime(x / 1000, tz = "UTC")`; set
`options(v2v.show_equivalent = FALSE)` to turn that message off.

## Examples

``` r
library(v2v)

chat <- twitch_chat(channels = "bobross", n = 5)
clean_dates(chat$date)
#> clean_dates() is the same as: lubridate::as_datetime(date / 1000, tz = "UTC")
#> This message is displayed once per session.
#> [1] "2018-11-20 01:24:41 UTC" "2018-11-21 01:36:41 UTC"
#> [3] "2018-11-21 08:42:22 UTC" "2018-11-19 04:21:13 UTC"
#> [5] "2018-11-21 10:37:51 UTC"
clean_dates(chat$date, tz = "America/Chicago")
#> [1] "2018-11-19 19:24:41 CST" "2018-11-20 19:36:41 CST"
#> [3] "2018-11-21 02:42:22 CST" "2018-11-18 22:21:13 CST"
#> [5] "2018-11-21 04:37:51 CST"

# The wrong way (do NOT do this):
as.POSIXct(chat$date, origin = "1970-01-01") # year 50,888
#> [1] "50855-06-28 19:34:57 UTC" "50858-04-02 03:32:14 UTC"
#> [3] "50859-01-22 18:11:20 UTC" "50853-02-01 09:50:10 UTC"
#> [5] "50859-04-12 23:01:44 UTC"
```
