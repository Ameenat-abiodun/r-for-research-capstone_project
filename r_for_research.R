

options(repos = c(CRAN = "https://cloud.r-project.org"))
install.packages(c("rbibutils", "Rdpack"))
install.packages("DAAG")
library(tidyverse)
library(DAAG)


# Importing data ----------------------------------------------------------
# Cuckoo Dataset
data("cuckoos")
cuckoo_tbl <- cuckoos
str(cuckoo_tbl)
summary(cuckoo_tbl)
head(cuckoo_tbl)
tail(cuckoo_tbl)

# Exploratory Data Analysis -----------------------------------------------

cck_tbl <- cuckoo_tbl |>
  select(-id)
cck_tbl

#Frequency of egg by species
cck_tbl |>
  count(species)


#Overall descriptive statistics
#individual
cck_tbl |>
  summarise(
    mean_length = mean(length),
    mean_breadth = mean(breadth),
    minimum_length = min(length),
    maximum_length = max(length),
    minimum_breadth = min(breadth),
    maximum_breadth = max(breadth),
    sd_len = sd(length),
    sd_br = sd(breadth)
    )
#descriptive at species level
cck_tbl |>
  summarise(
    .by = species,
    mean_length = mean(length),
    mean_breadth = mean(breadth),
    minimum_length = min(length),
    maximun_length = max(length),
    minimum_breadth = min(breadth),
    maximun_breadth = max(breadth),
    sd_length = sd(length),
    sd_breadth = sd(breadth)
  )

# Visualization -----------------------------------------------------------

cck_tbl |>
  summarise(
    .by = species,
    avg_length = mean(length)) |>
  ggplot(
    mapping = aes(
      x = species,
      y =avg_length
    )
  ) + 
  geom_col(fill = "lightblue") +
  labs(
  x = "Species",
  y = "Average length (mm)",
title = "Average Egg Length Across Six Species",
caption = "Designed by: Ameenat Ade | Data Source: DAGG Package in R"
) +
  theme_classic()

# Frequency of Egg Species ------------------------------------------------


cck_tbl |>
  ggplot(aes(species)
         ) +
  geom_bar(fill = "lightgreen") +
  labs(
    x = "Species",
    y = "Frequency",
    title = "Distribution of Cuckoo Egg Species"
  ) + 
  theme_classic()



 # Boxplot for Breadth -----------------------------------------------------

cuckoo_tbl |>
ggplot(aes(species, breadth)) +
geom_boxplot(fill = 'tomato',
            colour = "black") +
labs(
  x = "Species",
  y = "Egg Breadth (mm)",
  title = "Distribution of Breadth for Cuckoo egg species") +
  theme_classic()


#Association
cuckoo_tbl |> 
  ggplot(aes(length, breadth)) +
  geom_point( col = "blue" ) + 
  geom_smooth( se = FALSE, 
              col = "gold",               
              method = "lm", formula = y ~ x ) + 
  labs( x = "Length (mm)",
        y = "Breadth (mm)",
        title = "Association between length and breadth of Cuckoo eggs", 
        subtitle = "Length and breadth show a positive association in these data." ) + 
  theme_light()

# Average Egg length across species
cck_tbl |>
summarise(
  .by = species,
  avg_length = mean(length)) |>
ggplot(
    mapping = aes(
    x = species,
    y = avg_length
    )
   ) + 
geom_col(fill = "lightblue") +
labs(
  x = "Species",
  y = "Average length (mm)",
  title = "Average Egg Length Across Six Species",
  caption = "Designed by: Ameenat Ade | Data Source: DAGG Package in R"
    ) +
theme_classic()

# Inferential Analysis -----------------------------------------------------
Anova_breath <- aov(breadth ~ species,
                    data = cck_tbl)
summary(Anova_breath)
TukeyHSD(Anova_breath)

#length
Anova_length <- aov(length ~ species,
                    data = cck_tbl)
summary(Anova_length)
TukeyHSD(Anova_length)

install.packages("TukeyC")
TukeyC::TukeyC(Anova_length)
TukeyC::TukeyC(Anova_breath)

#Shapiro Test
shapiro.test(residuals(Anova_breath))
shapiro.test(residuals(Anova_length))
