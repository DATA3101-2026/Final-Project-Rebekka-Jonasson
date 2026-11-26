library(tidyverse)
library(ggplot2)
library(dplyr)
library(readr)
library(stringr)
library(lubridate)

#---- Making the heart rate files for date range ----
# merge all heart rate files for summer 2025
start_date <- as.Date("2025-06-30")
end_date <- as.Date("2025-07-25")

file_list <- list.files(path = "data/raw/Heart Rate", full.names = TRUE, pattern = "\\.csv")

file_dates <- as.Date(str_extract(basename(file_list), "\\d{4}-\\d{2}-\\d{2}"))

file_list <- file_list[!is.na(file_dates) & file_dates >= start_date & file_dates <= end_date]

length(file_list)

combined_data <- do.call(rbind, lapply(file_list, read.csv))
write.csv(combined_data, "data/clean/2025_heart_rate.csv", row.names = FALSE)

file_dates <- as.Date(str_extract(basename(file_list), "\\d{8}"), format = "%Y%m%d")

# merge all heart rate files for summer 2026
start_date <- as.Date("2026-06-1")
end_date <- as.Date("2026-06-26")

file_list <- list.files(path = "data/raw/Heart Rate", full.names = TRUE, pattern = "\\.csv")

file_dates <- as.Date(str_extract(basename(file_list), "\\d{4}-\\d{2}-\\d{2}"))

file_list <- file_list[!is.na(file_dates) & file_dates >= start_date & file_dates <= end_date]

length(file_list)

combined_data <- do.call(rbind, lapply(file_list, read.csv))
write.csv(combined_data, "data/clean/2026_heart_rate.csv", row.names = FALSE)

file_dates <- as.Date(str_extract(basename(file_list), "\\d{8}"), format = "%Y%m%d")


# ---- filtering files ----

# ----- finding total max, min and median -----
# Min, median and max of heart rate in total summer 2025

summer_2025 <- read.csv("data/clean/2025_heart_rate.csv")

numbers <- summer_2025$"beats.per.minute"

min_val <- min(numbers, na.rm = TRUE)
middle_val <- median(numbers, na.rm = TRUE)
max_val <- max(numbers, na.rm = TRUE)

print(paste("Min:", min_val, "| Median:", middle_val, "| Max:", max_val))

# Min, median and max of heart rate in total summer 2026

summer_2026 <- read.csv("data/clean/2026_heart_rate.csv")

numbers <- summer_2026$"beats.per.minute"

min_val <- min(numbers, na.rm = TRUE)
middle_val <- median(numbers, na.rm = TRUE)
max_val <- max(numbers, na.rm = TRUE)
 
print(paste("Min:", min_val, "| Median:", middle_val, "| Max:", max_val))

# ----- hourly stats of max min and median -----
# summer 2025
hourly_stats_2025 <- summer_2025 %>%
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
hourly_stats_2026 <- summer_2026 %>%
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

hourly_stats %>%
  pivot_longer(c(min_bpm, median_bpm, max_bpm),
               names_to = "stat", values_to = "bpm") %>%
  ggplot(aes(x = hour, y = bpm, color = stat)) +
  geom_line() +
  scale_color_manual(
    values = c(min_bpm = "blue", median_bpm = "green", max_bpm = "red"),
    labels = c("Max", "Median", "Min"),
    breaks = c("max_bpm", "median_bpm", "min_bpm")
  ) +
  labs(
    title = "Min, Median and Max BPM by Hour in Summer 2026",
    x = "Time",
    y = "Beats per minute",
    color = NULL
  )
 
# Min, median and max of heart rate in total summer 2025

summer_2025 <- read.csv("data/clean/2025_heart_rate.csv")

numbers <- summer_2025$"beats.per.minute"

min_val <- min(numbers, na.rm = TRUE)
middle_val <- median(numbers, na.rm = TRUE)
max_val <- max(numbers, na.rm = TRUE)

print(paste("Min:", min_val, "| Median:", middle_val, "| Max:", max_val))


# Min, median and max of heart rate in total summer 2026

summer_2026 <- read.csv("data/clean/2026_heart_rate.csv")

numbers <- summer_2026$"beats.per.minute"

min_val <- min(numbers, na.rm = TRUE)
middle_val <- median(numbers, na.rm = TRUE)
max_val <- max(numbers, na.rm = TRUE)

print(paste("Min:", min_val, "| Median:", middle_val, "| Max:", max_val))


