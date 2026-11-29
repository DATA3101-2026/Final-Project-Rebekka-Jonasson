#combine bpm and weather data
library(dplyr)
library(lubridate)

#combined the wednesday data from both heart rate and weather
combined_wed_2025 <- left_join(wednesday_bpm_2025, wednesday_temp_2025, by = c("week", "hr"))
combined_wed_2026 <- left_join(wednesday_bpm_2026, wednesday_temp_2026, by = c("week", "hr"))


# Finds the probability between the min, median and min temperature with the median                    
combined_wed_2025 %>%
  select(min_bpm, median_bpm, max_bpm, median_temp) %>%
  cor(use = "complete.obs") %>%
  round(2)

combined_wed_2026 %>%
  select(min_bpm, median_bpm, max_bpm, median_temp) %>%
  cor(use = "complete.obs") %>%
  round(2)



# Graphs of the correlation between heart rate and temperature (median for both)
ggplot(combined_wed_2025, aes(x = median_temp, y = median_bpm)) +
  geom_line(aes(color = factor(week), group = week)) + 
  geom_smooth(method = "lm", se = TRUE, color = "black") +
  labs(x = "Temperature (°C)", y = "Median BPM", color = "Wednesday")
ggsave("images/2026Correlation.png")

ggplot(combined_wed_2026, aes(x = median_temp, y = median_bpm)) +
  geom_line(aes(color = factor(week), group = week)) +
  geom_smooth(method = "lm", se = TRUE, color = "black") +
  labs(x = "Temperature (°C)", y = "Median BPM", color = "Wednesday")
ggsave("images/2026Correlation.png")




# Graphs of both bpm and heart rate, for each wednesday of the week
combined_wed_2025 %>%
  pivot_longer(
    c(min_bpm, median_bpm, max_bpm, min_temp, median_temp, max_temp),
    names_to  = c("stat", "measure"),    # "min_bpm" -> stat = "min", measure = "bpm"
    names_sep = "_",
    values_to = "value"
  ) %>%
  mutate(
    stat = factor(stat, levels = c("max", "median", "min")),
    measure = factor(measure, levels = c("bpm", "temp"),
                     labels = c("Heart rate (BPM)", "Temperature (°C)"))
  ) %>%
  ggplot(aes(x = hr, y = value, color = stat)) +
  geom_line() +
  facet_grid(measure ~ week, scales = "free", switch = "y") +
  scale_color_manual(
    values = c(min = "blue", median = "green", max = "red"),
    labels = c("Max", "Median", "Min")
  ) +
  scale_x_datetime(date_breaks = "1 hour", date_labels = "%H") +
  labs(
    title = "BPM and Temperature on Wednesdays 06:00-12:00 2026",
    x = "Hour of day",
    y = NULL,
    color = NULL
  ) +
  theme(strip.placement = "outside")



combined_wed_2026 %>%
  pivot_longer(
    c(min_bpm, median_bpm, max_bpm, min_temp, median_temp, max_temp),
    names_to  = c("stat", "measure"),    # "min_bpm" -> stat = "min", measure = "bpm"
    names_sep = "_",
    values_to = "value"
  ) %>%
  mutate(
    stat = factor(stat, levels = c("max", "median", "min")),
    measure = factor(measure, levels = c("bpm", "temp"),
                     labels = c("Heart rate (BPM)", "Temperature (°C)"))
  ) %>%
  ggplot(aes(x = hr, y = value, color = stat)) +
  geom_line() +
  facet_grid(measure ~ week, scales = "free", switch = "y") +
  scale_color_manual(
    values = c(min = "blue", median = "green", max = "red"),
    labels = c("Max", "Median", "Min")
  ) +
  scale_x_datetime(date_breaks = "1 hour", date_labels = "%H") +
  labs(
    title = "BPM and Temperature on Wednesdays 06:00-12:00 2026",
    x = "Hour of day",
    y = NULL,
    color = NULL
  ) +
  theme(strip.placement = "outside")



