library(dplyr)
library(ggplot2)
library(readr)
library(tidyr)

source("scripts/01_import.R")


# Figure 5: PCA


pca_data <- cdi %>%
  filter(
    Question %in% c(
      "Obesity among adults aged >= 18 years",
      "No leisure-time physical activity among adults aged >= 18 years",
      "Healthy weight among adults aged >= 18 years",
      "Meeting aerobic physical activity guidelines for substantial health benefits among adults aged >= 18 years"
    ),
    YearStart == 2015,
    StratificationCategory1 == "Overall",
    Stratification1 == "Overall",
    DataValueType == "Age-adjusted Prevalence",
    LocationAbbr %in% state.abb
  ) %>%
  select(
    LocationDesc,
    LocationAbbr,
    Question,
    DataValue
  ) %>%
  mutate(
    DataValue = as.numeric(DataValue)
  ) %>%
  pivot_wider(
    names_from = Question,
    values_from = DataValue
  ) %>%
  rename(
    Obesity = `Obesity among adults aged >= 18 years`,
    Inactivity = `No leisure-time physical activity among adults aged >= 18 years`,
    AerobicActivity = `Meeting aerobic physical activity guidelines for substantial health benefits among adults aged >= 18 years`,
    HealthyWeight = `Healthy weight among adults aged >= 18 years`
  )

pca_result <- prcomp(
  pca_data %>%
    select(
      Obesity,
      Inactivity,
      AerobicActivity,
      HealthyWeight
    ),
  scale. = TRUE
)

pca_scores <- as.data.frame(pca_result$x) %>%
  mutate(
    LocationDesc = pca_data$LocationDesc,
    LocationAbbr = pca_data$LocationAbbr
  )

figure5 <- ggplot(
  pca_scores,
  aes(
    x = PC1,
    y = PC2,
    label = LocationAbbr
  )
) +
  geom_point() +
  geom_text(
    vjust = -0.7,
    size = 3
  ) +
  labs(
    title = "PCA of State Nutrition, Activity, and Weight Indicators",
    x = "Principal Component 1 (82.3%)",
    y = "Principal Component 2 (14.7%)"
  ) +
  theme_minimal()

ggsave(
  "figures/figure5_pca_states.png",
  plot = figure5,
  width = 8,
  height = 6,
  dpi = 300
)