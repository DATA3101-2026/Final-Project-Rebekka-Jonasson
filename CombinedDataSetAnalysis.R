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


ggplot(combined_wed_2026, aes(x = median_temp, y = median_bpm)) +
  geom_line(aes(color = factor(week), group = week)) +
  geom_smooth(method = "lm", se = TRUE, color = "black") +
  labs(x = "Temperature (°C)", y = "Median BPM", color = "Wednesday")

