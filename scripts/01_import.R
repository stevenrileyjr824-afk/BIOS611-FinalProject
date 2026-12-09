library(dplyr)
library(ggplot2)
library(readr)
library(tidyr)

cdi <- read_csv("data/U.S._Chronic_Disease_Indicators.csv")

obesity_2015 <- cdi %>%
  filter(
    Question == "Obesity among adults aged >= 18 years",
    YearStart == 2015,
    StratificationCategory1 == "Overall",
    Stratification1 == "Overall",
    DataValueType == "Age-adjusted Prevalence",
    LocationAbbr %in% state.abb
  ) %>%
  mutate(DataValue = as.numeric(DataValue)) %>%
  select(LocationDesc, LocationAbbr, DataValue)

figure1 <- ggplot(
  obesity_2015,
  aes(x = reorder(LocationAbbr, DataValue), y = DataValue)
) +
  geom_col() +
  coord_flip() +
  labs(
    title = "Adult Obesity Prevalence by State, 2015",
    x = "State",
    y = "Age-adjusted obesity prevalence (%)"
  ) +
  theme_minimal() +
  theme(
    axis.text.y = element_text(size = 8)
  )

ggsave(
  "figures/figure1_obesity_by_state.png",
  plot = figure1,
  width = 8,
  height = 10,
  dpi = 300
)
