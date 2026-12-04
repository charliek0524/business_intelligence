campus = jsonlite::fromJSON("https://isa401-find-your-seat.vercel.app/campus.json")

campus$Farmer$floors$`1`$sections # campus[[4]]


library(httr2)

resp <- request("https://data.cincinnati-oh.gov/resource/7iz8-ecuw.json") |>
  req_url_query("$limit" = 5000) |> 
  req_perform() |>
  resp_body_json()

crash_df = resp |> dplyr::bind_rows() |> 
  dplyr::mutate(event_date = lubridate::ymd_hms(eventdate) ) |> 
  dplyr::filter(event_date >= lubridate::ymd("2026-07-01") & event_date < lubridate::ymd("2026-08-01"))
resp |> dplyr::distinct(instanceid) |> nrow() # number of unique crashes [1166]

as.integer(resp[[1]]$n)
https://data.cincinnati-oh.gov/resource/7iz8-ecuw.json