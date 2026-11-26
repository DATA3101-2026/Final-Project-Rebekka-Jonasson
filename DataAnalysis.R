library(tidyverse)
library(ggplot2)
library(dplyr)
library(readr)
library(stringr)


# merge all heart rate files for summer 2025
start_date <- as.Date("2025-06-30")
end_date <- as.Date("2025-07-25")

file_list <- list.files(path = "data/raw/Heart Rate", full.names = TRUE, pattern = "\\.csv")

file_dates <- as.Date(str_extract(basename(file_list), "\\d{4}-\\d{2}-\\d{2}"))

file_list <- file_list[!is.na(file_dates) & file_dates >= start_date & file_dates <= end_date]

length(file_list)

combined_data <- do.call(rbind, lapply(file_list, read.csv))
write.csv(combined_data, "data/clean/2025heart_rate.csv", row.names = FALSE)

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








