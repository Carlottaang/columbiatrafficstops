### 2025 traffic stop data ---- 

# load packages ----
library(tidyverse)
library(here)


# load data ----
traffic_stops <- read_csv(here("data/CPD_vehicle_stop_data_2025.csv")) |> 
  janitor::clean_names()

# data exploration ----
traffic_stops |> skimr::skim_without_charts()

# 107 variables, mostly numeric 
# 18,980 recorded incidents
# missingness is not much of an issue, except for search_duration


traffic_2025 <- traffic_stops |>  
  group_by(race) |> 
  summarize(count = n())

ggplot(traffic_2025, aes(x = race, y = count)) +
  geom_col() 

ggplot(traffic_stops)



traffic_stops |> 
  filter(srch_initiated == "Y") |> 
  count(race, sex) |> 
  view()

traffic_stops |> 
  filter(srch_initiated == "N") |> 
  count(race, sex) |> 
  view()

traffic_stops |> 
  count(beat) |> 
  view()

