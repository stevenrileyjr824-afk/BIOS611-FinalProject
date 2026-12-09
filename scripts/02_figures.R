library(dplyr)
library(ggplot2)
library(readr)
library(tidyr)

# Load the data and Figure 1 objects
source("scripts/01_import.R")



# Figure 2: Obesity over time


obesity_trend <- cdi %>%
  filter(
    Question == "Obesity among adults aged >= 18 years",
    StratificationCategory1 == "Overall",
    Stratification1 == "Overall",
    DataValueType == "Age-adjusted Prevalence",
    LocationDesc %in% c(
      "North Carolina",
      "California",
      "Mississippi",
      "Colorado"
    )
  ) %>%
  mutate(DataValue = as.numeric(DataValue)) %>%
  select(YearStart, LocationDesc, DataValue)

figure2 <- ggplot(
  obesity_trend,
  aes(
    x = YearStart,
    y = DataValue,
    group = LocationDesc,
    color = LocationDesc
  )
) +
  geom_line(linewidth = 1) +
  geom_point(size = 2) +
  labs(
    title = "Adult Obesity Prevalence Over Time",
    x = "Year",
    y = "Age-adjusted obesity prevalence (%)",
    color = "State"
  ) +
  theme_minimal()

ggsave(
  "figures/figure2_obesity_trend.png",
  plot = figure2,
  width = 8,
  height = 5,
  dpi = 300
)



# Figure 3: Obesity by gender


obesity_gender_2015 <- cdi %>%
  filter(
    Question == "Obesity among adults aged >= 18 years",
    YearStart == 2015,
    StratificationCategory1 == "Gender",
    Stratification1 %in% c("Male", "Female"),
    DataValueType == "Age-adjusted Prevalence",
    LocationDesc %in% c(
      "California",
      "Colorado",
      "Mississippi",
      "North Carolina"
    )
  ) %>%
  mutate(DataValue = as.numeric(DataValue)) %>%
  select(LocationDesc, Stratification1, DataValue)

figure3 <- ggplot(
  obesity_gender_2015,
  aes(
    x = LocationDesc,
    y = DataValue,
    fill = Stratification1
  )
) +
  geom_col(position = "dodge") +
  labs(
    title = "Adult Obesity by Gender, 2015",
    x = "State",
    y = "Age-adjusted obesity prevalence (%)",
    fill = "Gender"
  ) +
  theme_minimal()

ggsave(
  "figures/figure3_obesity_gender_2015.png",
  plot = figure3,
  width = 8,
  height = 5,
  dpi = 300
)



# Figure 4: Obesity and physical inactivity


inactivity_2015 <- cdi %>%
  filter(
    Question == "No leisure-time physical activity among adults aged >= 18 years",
    YearStart == 2015,
    StratificationCategory1 == "Overall",
    Stratification1 == "Overall",
    DataValueType == "Age-adjusted Prevalence",
    LocationAbbr %in% state.abb
  ) %>%
  mutate(DataValue = as.numeric(DataValue)) %>%
  select(LocationAbbr, Inactivity = DataValue)

obesity_inactivity <- obesity_2015 %>%
  select(
    LocationDesc,
    LocationAbbr,
    Obesity = DataValue
  ) %>%
  inner_join(
    inactivity_2015,
    by = "LocationAbbr"
  )

figure4 <- ggplot(
  obesity_inactivity,
  aes(x = Inactivity, y = Obesity)
) +
  geom_point() +
  geom_smooth(
    method = "lm",
    se = FALSE
  ) +
  labs(
    title = "Adult Obesity and Physical Inactivity, 2015",
    x = "No leisure-time physical activity (%)",
    y = "Age-adjusted obesity prevalence (%)"
  ) +
  theme_minimal()

ggsave(
  "figures/figure4_obesity_inactivity.png",
  plot = figure4,
  width = 7,
  height = 5,
  dpi = 300
)