library(dplyr)     # dataframe manipulation
library(lubridate) # date and times
library(ggplot2)   # graphs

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
  scale_y_continuous(breaks = c(0, 40, 80, 120)) +
  coord_cartesian(ylim = c(40, 120)) +
  scale_x_continuous(breaks = c(20, 25, 30, 35, 40)) +
  coord_cartesian(xlim = c(20, 40)) +
  labs(x = "Temperature (°C)", y = "Median BPM", color = "Wednesday",
       title = "Correlation between BPM and Temperature on Wednesdays (6:00-12:00), July 2025")
ggsave("images/2025Correlation.png", dpi = 300)

ggplot(combined_wed_2026, aes(x = median_temp, y = median_bpm)) +
  geom_line(aes(color = factor(week), group = week)) +
  geom_smooth(method = "lm", se = TRUE, color = "black") +
  scale_y_continuous(breaks = c(0, 40, 80, 120)) +
  coord_cartesian(ylim = c(40, 120)) +
  scale_x_continuous(breaks = c(20, 25, 30, 35, 40)) +
  coord_cartesian(xlim = c(20, 40)) +
  labs(x = "Temperature (°C)", y = "Median BPM", color = "Wednesday",
       title = "Correlation between BPM and Temperature on Wednesdays (6:00-12:00), June 2026")
ggsave("images/2026Correlation.png", dpi = 300)




# Graphs of both bpm and heart rate, for each Wednesday of the week

# Shows graphs of both min, median and max bpm each wednesday of the week in July 2025,
# and below the temperature of of each week
# all during 6:00 to 12:00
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
  scale_x_datetime(date_breaks = "1 hour", date_labels = "%H") + # Hour
  labs(
    title = "BPM and Temperature on Wednesdays (6:00-12:00), 2025",
    x = "Hour of day",
    y = NULL,
    color = NULL
  ) +
  theme(strip.placement = "outside")
ggsave("images/2025BPMandTemperature.png", dpi = 300)


# Shows graphs of both min, median and max bpm each wednesday of the week in July 2025,
# and below the temperature of of each week
# all during 6:00 to 12:00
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
  scale_x_datetime(date_breaks = "1 hour", date_labels = "%H") + # Hour
  labs(
    title = "BPM and Temperature on Wednesdays (6:00-12:00), 2026",
    x = "Hour of day",
    y = NULL,
    color = NULL
  ) +
  theme(strip.placement = "outside")
ggsave("images/2026BPMandTemperature.png", dpi = 300)



