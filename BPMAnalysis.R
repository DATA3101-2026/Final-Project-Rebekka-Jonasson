library(tidyverse) # contains many packages
library(ggplot2) # graphs
library(dplyr) # dataframe manipulation
library(readr) # imports csv files
library(stringr) # string manipulation
library(lubridate) # date and times

#---- Making the heart rate files for date range ----
# merge all heart rate files for summer 2025
start_date <- as.Date("2025-06-30")
end_date <- as.Date("2025-07-25")

file_list <- list.files(path = "data/raw/Heart Rate", full.names = TRUE, pattern = "\\.csv")

file_dates <- as.Date(str_extract(basename(file_list), "\\d{4}-\\d{2}-\\d{2}")) # Matches 4 numbers, 2 numbers, 2 numbers (Date format)

file_list <- file_list[!is.na(file_dates) & file_dates >= start_date & file_dates <= end_date]

length(file_list)

combined_data <- do.call(rbind, lapply(file_list, read.csv))
write.csv(combined_data, "data/clean/2025_heart_rate.csv", row.names = FALSE)

file_dates <- as.Date(str_extract(basename(file_list), "\\d{8}"), format = "%Y%m%d")

# merge all heart rate files for summer 2026
start_date <- as.Date("2026-06-1")
end_date <- as.Date("2026-06-26")

file_list <- list.files(path = "data/raw/Heart Rate", full.names = TRUE, pattern = "\\.csv")

file_dates <- as.Date(str_extract(basename(file_list), "\\d{4}-\\d{2}-\\d{2}")) # Matches 4 numbers, 2 numbers, 2 numbers (Date format)

file_list <- file_list[!is.na(file_dates) & file_dates >= start_date & file_dates <= end_date]

length(file_list)

combined_data <- do.call(rbind, lapply(file_list, read.csv))
write.csv(combined_data, "data/clean/2026_heart_rate.csv", row.names = FALSE)

file_dates <- as.Date(str_extract(basename(file_list), "\\d{8}"), format = "%Y%m%d")


# ---- filtering files ----
# ----- finding total max, min and median -----
# Min, median and max of heart rate in total summer 2025

month_summer_2025 <- read.csv("data/clean/2025_heart_rate.csv")

bpm_month <- month_summer_2025$"beats.per.minute"

min_val <- min(bpm_month, na.rm = TRUE)
middle_val <- median(bpm_month, na.rm = TRUE)
max_val <- max(bpm_month, na.rm = TRUE)

print(paste("Min:", min_val, "| Median:", middle_val, "| Max:", max_val))

# Min, median and max of heart rate in total summer 2026

month_summer_2026 <- read.csv("data/clean/2026_heart_rate.csv")

bpm_month <- month_summer_2026$"beats.per.minute"

min_val <- min(bpm_month, na.rm = TRUE)
middle_val <- median(bpm_month, na.rm = TRUE)
max_val <- max(bpm_month, na.rm = TRUE)
print(paste("Min:", min_val, "| Median:", middle_val, "| Max:", max_val))

# ----- hourly stats of max min and median -----

# months
# summer 2025
hourly_stats_2025 <- month_summer_2025 %>%
  mutate(
    timestamp = ymd_hms(timestamp),
    hour = floor_date(timestamp, unit = "hour")
  ) %>%
  filter(beats.per.minute >= 30, beats.per.minute <= 220) %>%#to keep min value from being improbable, like 1
  group_by(hour) %>%
  summarise(
    min_bpm = min(beats.per.minute, na.rm = TRUE),
    median_bpm = median(beats.per.minute, na.rm = TRUE),
    max_bpm = max(beats.per.minute, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  )
  
print(hourly_stats_2025)

# summer 2026
hourly_stats_2026 <- month_summer_2026 %>%
  mutate(
    timestamp = ymd_hms(timestamp),
    hour = floor_date(timestamp, unit = "hour")
  ) %>%
  filter(beats.per.minute >= 30, beats.per.minute <= 220) %>%#to keep min value from being improbable, like 1
  group_by(hour) %>%
  summarise(
    min_bpm = min(beats.per.minute, na.rm = TRUE),
    median_bpm = median(beats.per.minute, na.rm = TRUE),
    max_bpm = max(beats.per.minute, na.rm = TRUE),
    n = n(),
    .groups = "drop"
    
    
  )

print(hourly_stats_2026)

#---- Graphs hour month ----

# 2025 hourly stats month graph
hourly_stats_2025 %>%
  pivot_longer(c(min_bpm, median_bpm, max_bpm),
               names_to = "stat", values_to = "bpm") %>%
  ggplot(aes(x = hour, y = bpm, color = stat)) +
  geom_line() +
  scale_color_manual(
    values = c(min_bpm = "blue", median_bpm = "green", max_bpm = "red"),
    labels = c("Max", "Median", "Min"),
    breaks = c("max_bpm", "median_bpm", "min_bpm")
  ) +
  scale_y_continuous(breaks = c(0, 50, 100, 150, 200)) +
  coord_cartesian(ylim = c(0, 200)) +
  labs(
    title = "Min, Median and Max BPM by Hour in Summer 2025",
    x = "Time",
    y = "Beats per minute",
    color = NULL
  )
ggsave("images/2025BPMMonths.png", dpi = 300)

# 2026 hourly stats month graph
hourly_stats_2026 %>%
  pivot_longer(c(min_bpm, median_bpm, max_bpm),
               names_to = "stat", values_to = "bpm") %>%
  ggplot(aes(x = hour, y = bpm, color = stat)) +
  geom_line() +
  scale_color_manual(
    values = c(min_bpm = "blue", median_bpm = "green", max_bpm = "red"),
    labels = c("Max", "Median", "Min"),
    breaks = c("max_bpm", "median_bpm", "min_bpm")
  ) +
  scale_y_continuous(breaks = c(0, 50, 100, 150, 200)) +
  coord_cartesian(ylim = c(0, 200)) +
  labs(
    title = "Min, Median and Max BPM by Hour in Summer 2026",
    x = "Time",
    y = "Beats per minute",
    color = NULL
  )
ggsave("images/2026BPMMonths.png", dpi = 300)

#---- Weeks -----
#summer 2025 in weeks
hourly_stats_2025 %>%
  filter(wday(hour, week_start = 1) <=5,
         lubridate::hour(hour) >= 6,
         lubridate::hour(hour) <= 12) %>%
  mutate(week = floor_date(hour, unit = "week", week_start = 1)) %>%   # weeks start on Monday
  pivot_longer(c(min_bpm, median_bpm, max_bpm),
               names_to = "stat", values_to = "bpm") %>%
  ggplot(aes(x = hour, y = bpm, color = stat)) +
  geom_line() +
  facet_wrap(~ week, scales = "free_x", ncol = 1) +
  scale_color_manual(
    values = c(min_bpm = "blue", median_bpm = "green", max_bpm = "red"),
    breaks = c("max_bpm", "median_bpm", "min_bpm"),
    labels = c("Max", "Median", "Min")
  ) +
  scale_y_continuous(breaks = c(0, 40, 80, 120, 160)) +
  coord_cartesian(ylim = c(0, 160)) +
  scale_x_datetime(date_breaks = "1 day", date_labels = "%a %m-%d") + # Weekday, month, day
  labs(
    title = "Min, Median and Max BPM by Hour in 2025 (6:00-12:00), per Work Week",
    x = "Time",
    y = "Beats per minute",
    color = NULL
  )
ggsave("images/2025BPMWeeks.png", dpi = 300)

# summer 2026 in weeks
hourly_stats_2026 %>%
  filter(wday(hour, week_start = 1) <=5,
         lubridate::hour(hour) >= 6,
         lubridate::hour(hour) <= 12) %>%
  mutate(week = floor_date(hour, unit = "week", week_start = 1)) %>%   # weeks start on Monday
  pivot_longer(c(min_bpm, median_bpm, max_bpm),
               names_to = "stat", values_to = "bpm") %>%
  ggplot(aes(x = hour, y = bpm, color = stat)) +
  geom_line() +
  facet_wrap(~ week, scales = "free_x", ncol = 1) +
  scale_color_manual(
    values = c(min_bpm = "blue", median_bpm = "green", max_bpm = "red"),
    breaks = c("max_bpm", "median_bpm", "min_bpm"),
    labels = c("Max", "Median", "Min")
  ) +
  scale_y_continuous(breaks = c(0, 40, 80, 120, 160)) +
  coord_cartesian(ylim = c(0, 160)) +
  scale_x_datetime(date_breaks = "1 day", date_labels = "%a %m-%d") +  # Weekday, month, day
  labs(
    title = "Min, Median and Max BPM by Hour in 2026 (6:00-12:00), per Work Week",
    x = "Time",
    y = "Beats per minute",
    color = NULL
  ) 
ggsave("images/2026BPMWeeks.png", dpi = 300)

# Min, median and max of heart rate each week summer 2025
weekly_stats_2025 <- month_summer_2025 %>%
  mutate(timestamp = ymd_hms(timestamp)) %>%
  filter(wday(timestamp, week_start = 1) <= 5,
         lubridate::hour(timestamp) %in% 6:12) %>%
  mutate(week = floor_date(timestamp, "week", week_start = 1)) %>%
  group_by(week) %>%
  summarise(
    min_bpm    = min(beats.per.minute, na.rm = TRUE),
    median_bpm = median(beats.per.minute, na.rm = TRUE),
    max_bpm    = max(beats.per.minute, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  )

print(weekly_stats_2025)

# Min, median and max of heart rate each week in summer 2026
weekly_stats_2026 <- month_summer_2026 %>%
  mutate(timestamp = ymd_hms(timestamp)) %>%
  filter(wday(timestamp, week_start = 1) <= 5,
         lubridate::hour(timestamp) %in% 6:12) %>%
  mutate(week = floor_date(timestamp, "week", week_start = 1)) %>%
  group_by(week) %>%
  summarise(
    min_bpm    = min(beats.per.minute, na.rm = TRUE),
    median_bpm = median(beats.per.minute, na.rm = TRUE),
    max_bpm    = max(beats.per.minute, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  )

print(weekly_stats_2026)

# Min, median and max of wednesdays per hour in summer 2025
# Wednesdays in 2025
wednesday_bpm_2025 <- month_summer_2025 %>%
  mutate(timestamp = ymd_hms(timestamp)) %>%
  filter(wday(timestamp, week_start = 1) == 3,
         lubridate::hour(timestamp) %in% 6:12) %>%
  mutate(week = floor_date(timestamp, "week", week_start = 3), # Show wednesdays
         hr = floor_date(timestamp, "hour")) %>%
  group_by(week, hr) %>%
  summarise(
    min_bpm    = min(beats.per.minute, na.rm = TRUE),
    median_bpm = median(beats.per.minute, na.rm = TRUE),
    max_bpm    = max(beats.per.minute, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  )
print(wednesday_bpm_2025)


wednesday_bpm_2025 %>%
  pivot_longer(c(min_bpm, median_bpm, max_bpm),
               names_to = "stat", values_to = "bpm") %>%  # "min_bpm", "median_bpm", "max_bpm" -> stat = "min", values_to = "bpm"
  ggplot(aes(x = hr, y = bpm, color = stat)) +
  geom_line() +
  facet_wrap(~ week, scales = "free_x", ncol = 1) +
  scale_color_manual(
    values = c(min_bpm = "blue", median_bpm = "green", max_bpm = "red"),
    breaks = c("max_bpm", "median_bpm", "min_bpm"),
    labels = c("Max", "Median", "Min")
  ) +
  scale_y_continuous(breaks = c(0,40, 80, 120, 160)) +
  coord_cartesian(ylim = c(0, 160)) +
  scale_x_datetime(date_breaks = "1 hour", date_labels = "%H:%M") +    # Hour:Minutes
  labs(
    title = "Min, Median and Max BPM by Hour in 2025, on Wednesdays",
    x = "Time",
    y = "Beats per minute",
    color = NULL
  )
ggsave("images/2025BPMWednesdays.png", dpi = 300)

# Min, median and max of wednesdays per hour in summer 2025
#Wednesdays in 2026
wednesday_bpm_2026 <- month_summer_2026 %>%
  mutate(timestamp = ymd_hms(timestamp)) %>%
  filter(wday(timestamp, week_start = 1) == 3,
         lubridate::hour(timestamp) %in% 6:12) %>%
  mutate(week = floor_date(timestamp, "week", week_start = 3), # Show wednesdays
         hr = floor_date(timestamp, "hour")) %>%
  group_by(week, hr) %>%
  summarise(
    min_bpm    = min(beats.per.minute, na.rm = TRUE),
    median_bpm = median(beats.per.minute, na.rm = TRUE),
    max_bpm    = max(beats.per.minute, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  )
print(wednesday_bpm_2026)


wednesday_bpm_2026 %>%
  pivot_longer(c(min_bpm, median_bpm, max_bpm),
               names_to = "stat", values_to = "bpm") %>%  # "min_bpm", "median_bpm", "max_bpm" -> stat = "min", values_to = "bpm"
  ggplot(aes(x = hr, y = bpm, color = stat)) +
  geom_line() +
  facet_wrap(~ week, scales = "free_x", ncol = 1) +
  scale_color_manual(
    values = c(min_bpm = "blue", median_bpm = "green", max_bpm = "red"),
    breaks = c("max_bpm", "median_bpm", "min_bpm"),
    labels = c("Max", "Median", "Min")
  ) +
  scale_y_continuous(breaks = c(0, 40, 80, 120, 160)) +
  coord_cartesian(ylim = c(0, 160)) +
  scale_x_datetime(date_breaks = "1 hour", date_labels = "%H:%M") +  # Hour:Minutes
  labs(
    title = "Min, Median and Max BPM by Hour in 2026 (6:00-12:00), on Wednesdays",
    x = "Time",
    y = "Beats per minute",
    color = NULL
  )
ggsave("images/2026BPMWednesdays.png", dpi = 300)