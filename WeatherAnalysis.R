library(tidyverse)
library(ggplot2)
library(dplyr)
library(readr)
library(stringr)
library(lubridate)

# ---- filtering files ----

# ----- finding total max, min and median -----
# Min, median and max of weather in total July 2025

month_temp_2025 <- read.csv("data/raw/July2025Weather.csv", skip = 3, check.names = FALSE) #skips rows that are not the temperature column

temp_month <- month_temp_2025$"temperature_2m (°C)"

min_temp <- min(temp_month, na.rm = TRUE)
median_temp <- median(temp_month, na.rm = TRUE)
max_temp <- max(temp_month, na.rm = TRUE)

print(paste("Min:", min_temp, "| Median:", median_temp, "| Max:", max_temp))

# Min, median and max of weather in June 2026

month_temp_2026 <- read.csv("data/raw/June2026Weather.csv", skip = 3, check.names = FALSE)

temp_month <- month_temp_2026$"temperature_2m (°C)"

min_temp <- min(temp_month, na.rm = TRUE)
median_temp <- median(temp_month, na.rm = TRUE)
max_temp <- max(temp_month, na.rm = TRUE)

print(paste("Min:", min_temp, "| Median:", median_temp, "| Max:", max_temp))

# ----- hourly stats of max min and median -----
# months
# summer 2025
hourly_temp_2025 <- month_temp_2025 %>%
  rename(temperature = "temperature_2m (°C)") %>%
  mutate(
    timestamp = ymd_hm(time),
    hour_of_day = hour(timestamp)
  ) %>%
  group_by(hour_of_day) %>%
  summarise(
    min_temp = min(temperature, na.rm = TRUE),
    median_temp = median(temperature, na.rm = TRUE),
    max_temp = max(temperature, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  )

print(hourly_temp_2025)

# summer 2026
hourly_temp_2026 <- month_temp_2026 %>%
  rename(temperature = "temperature_2m (°C)") %>%
  mutate(
    timestamp = ymd_hm(time),
    hour_of_day = hour(timestamp)
  ) %>%
  group_by(hour_of_day) %>%
  summarise(
    min_temp = min(temperature, na.rm = TRUE),
    median_temp = median(temperature, na.rm = TRUE),
    max_temp = max(temperature, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  )

print(hourly_temp_2026)

#---- Graphs hour month ----

# 2025 hourly stats month graph
hourly_temp_2025 %>%
  pivot_longer(c(min_temp, median_temp, max_temp),
               names_to = "stat", values_to = "temp") %>%
  ggplot(aes(x = hour_of_day, y = temp, color = stat)) +
  geom_line() +
  scale_color_manual(
    values = c(min_temp = "blue", median_temp = "green", max_temp = "red"),
    labels = c("Max", "Median", "Min"),
    breaks = c("max_temp", "median_temp", "min_temp")
  ) +
  labs(
    title = "Min, Median and Max Temperature by Hour in Summer 2025",
    x = "Time",
    y = "Temperature (°C)",
    color = NULL
  )
ggsave("images/2025WeatherMonth.png")

# 2026 hourly stats month graph
hourly_temp_2026 %>%
  pivot_longer(c(min_temp, median_temp, max_temp),
               names_to = "stat", values_to = "temp") %>%
  ggplot(aes(x = hour_of_day, y = temp, color = stat)) +
  geom_line() +
  scale_color_manual(
    values = c(min_temp = "blue", median_temp = "green", max_temp = "red"),
    labels = c("Max", "Median", "Min"),
    breaks = c("max_temp", "median_temp", "min_temp")
  ) +
  labs(
    title = "Min, Median and Max Temperature by Hour in Summer 2026",
    x = "Time",
    y = "Temperature (°C)",
    color = NULL
  )

ggsave("images/2026WeatherMonth.png")


#---- Weeks -----
#summer 2025
weekday_morning_2025 <- month_temp_2025 %>%
  rename(temperature = "temperature_2m (°C)") %>%
  mutate(
    timestamp = ymd_hm(time),
    date = as_date(timestamp),
    hr = lubridate::hour(timestamp)
  ) %>%
  filter(
    wday(timestamp, week_start = 1) <= 5,   # Mon-Fri
    hr >= 6, hr <= 12                       # 06:00-12:00
  ) %>%
  group_by(date) %>%
  summarise(
    min_temp    = min(temperature, na.rm = TRUE),
    median_temp = median(temperature, na.rm = TRUE),
    max_temp    = max(temperature, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  mutate(week = floor_date(date, unit = "week", week_start = 1))

weekday_morning_2025 %>%
  pivot_longer(c(min_temp, median_temp, max_temp),
               names_to = "stat", values_to = "temp") %>%
  ggplot(aes(x = date, y = temp, color = stat)) +
  geom_line() +
  facet_wrap(~ week, scales = "free_x", ncol = 1) +
  scale_color_manual(
    values = c(min_temp = "blue", median_temp = "green", max_temp = "red"),
    breaks = c("max_temp", "median_temp", "min_temp"),
    labels = c("Max", "Median", "Min")
  ) +
  scale_x_date(date_breaks = "1 day", date_labels = "%a %m-%d") +
  labs(
    title = "Min, Median and Max Temp (06:00-12:00) in 2025, per Work Week",
    x = "Date",
    y = "Temperature (°C)",
    color = NULL
  )
ggsave("images/2025WeatherWeeks.png")




# summer 2026
weekday_morning_2026 <- month_temp_2026 %>%
  rename(temperature = "temperature_2m (°C)") %>%
  mutate(
    timestamp = ymd_hm(time),
    date = as_date(timestamp),
    hr = lubridate::hour(timestamp)
  ) %>%
  filter(
    wday(timestamp, week_start = 1) <= 5,   # Mon-Fri
    hr >= 6, hr <= 12                       # 06:00-12:00
  ) %>%
  group_by(date) %>%
  summarise(
    min_temp    = min(temperature, na.rm = TRUE),
    median_temp = median(temperature, na.rm = TRUE),
    max_temp    = max(temperature, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  mutate(week = floor_date(date, unit = "week", week_start = 1))

weekday_morning_2026 %>%
  pivot_longer(c(min_temp, median_temp, max_temp),
               names_to = "stat", values_to = "temp") %>%
  ggplot(aes(x = date, y = temp, color = stat)) +
  geom_line() +
  facet_wrap(~ week, scales = "free_x", ncol = 1) +
  scale_color_manual(
    values = c(min_temp = "blue", median_temp = "green", max_temp = "red"),
    breaks = c("max_temp", "median_temp", "min_temp"),
    labels = c("Max", "Median", "Min")
  ) +
  scale_x_date(date_breaks = "1 day", date_labels = "%a %m-%d") +
  labs(
    title = "Min, Median and Max Temp (06:00-12:00) in 2026, per Work Week",
    x = "Date",
    y = "Temperature (°C)",
    color = NULL
  ) 
ggsave("images/2026WeatherWeeks.png")


# Min, median and max of temperature in total summer 2025 during work week
weekly_stats_2025 <- month_temp_2025 %>%
  rename(temperature = "temperature_2m (°C)") %>%
  mutate(
    timestamp = ymd_hm(time),
    hour_of_day = hour(timestamp),
    hr = lubridate::hour(timestamp)
  ) %>%
  filter(
    wday(timestamp, week_start = 1) <= 5,   # Mon-Fri
    hr >= 6, hr <= 12                       # 06:00-12:00
  ) %>%
  mutate(week = floor_date(timestamp, "week", week_start = 1)) %>%
  group_by(week) %>%
  summarise(
    min_temp = min(temperature, na.rm = TRUE),
    median_temp = median(temperature, na.rm = TRUE),
    max_temp = max(temperature, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  )

print(weekly_stats_2025)


# Min, median and max of temperature in total summer 2026 during work week
weekly_temp_2026 <- month_temp_2026 %>%
  rename(temperature = "temperature_2m (°C)") %>%
  mutate(
    timestamp = ymd_hm(time),
    hour_of_day = hour(timestamp),
  hr = lubridate::hour(timestamp)
  ) %>%
  filter(
    wday(timestamp, week_start = 1) <= 5,   # Mon-Fri
    hr >= 6, hr <= 12                       # 06:00-12:00
  ) %>%
  mutate(week = floor_date(timestamp, "week", week_start = 1)) %>%
  group_by(week) %>%
  summarise(
    min_temp = min(temperature, na.rm = TRUE),
    median_temp = median(temperature, na.rm = TRUE),
    max_temp = max(temperature, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  )

print(weekly_temp_2026)

# ----- Wednesdays ------
# Min, median and max of wednesdays in summer 2025
#Wednesdays in 2025
wednesday_temp_2025 <- month_temp_2025 %>%
  rename(temperature = "temperature_2m (°C)") %>%
  mutate(timestamp = ymd_hm(time)) %>%
  filter(wday(timestamp, week_start = 1) == 3,
         lubridate::hour(timestamp) %in% 6:12) %>%
  mutate(week = floor_date(timestamp, "week", week_start = 1),
         hr = floor_date(timestamp, "hour")) %>%
  group_by(week, hr) %>%
  summarise(
    min_temp    = min(temperature, na.rm = TRUE),
    median_temp = median(temperature, na.rm = TRUE),
    max_temp    = max(temperature, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  )
print(wednesday_temp_2025)


wednesday_temp_2025 %>%
  pivot_longer(c(min_temp, median_temp, max_temp),
               names_to = "stat", values_to = "temp") %>%
  ggplot(aes(x = hr, y = temp, color = stat)) +
  geom_line() +
  facet_wrap(~ week, scales = "free_x", ncol = 1) +
  scale_color_manual(
    values = c(min_temp = "blue", median_temp = "green", max_temp = "red"),
    breaks = c("max_temp", "median_temp", "min_temp"),
    labels = c("Max", "Median", "Min")
  ) +
  scale_x_datetime(date_breaks = "1 hour", date_labels = "%H:%M") +
  labs(
    title = "Min, Median and Max Temperature by Hour in 2025, on Wednesdays",
    x = "Time",
    y = "Temperature",
    color = NULL
  )
ggsave("images/2025WeatherWednesdays.png")

#Wednesdays in 2026
wednesday_temp_2026 <- month_temp_2026 %>%
  rename(temperature = "temperature_2m (°C)") %>%
  mutate(timestamp = ymd_hm(time)) %>%
  filter(wday(timestamp, week_start = 1) == 3,
         lubridate::hour(timestamp) %in% 6:12) %>%
  mutate(week = floor_date(timestamp, "week", week_start = 1),
         hr = floor_date(timestamp, "hour")) %>%
  group_by(week, hr) %>%
  summarise(
    min_temp    = min(temperature, na.rm = TRUE),
    median_temp = median(temperature, na.rm = TRUE),
    max_temp    = max(temperature, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  )
print(wednesday_temp_2026)


wednesday_temp_2026 %>%
  pivot_longer(c(min_temp, median_temp, max_temp),
               names_to = "stat", values_to = "temp") %>%
  ggplot(aes(x = hr, y = temp, color = stat)) +
  geom_line() +
  facet_wrap(~ week, scales = "free_x", ncol = 1) +
  scale_color_manual(
    values = c(min_temp = "blue", median_temp = "green", max_temp = "red"),
    breaks = c("max_temp", "median_temp", "min_temp"),
    labels = c("Max", "Median", "Min")
  ) +
  scale_x_datetime(date_breaks = "1 hour", date_labels = "%H:%M") +
  labs(
    title = "Min, Median and Max Temperature by Hour in 2026, on Wednesdays",
    x = "Time",
    y = "Temperature",
    color = NULL
  )
ggsave("images/2026WeatherWednesdays.png")
