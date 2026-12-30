---
title: "Distribution of Cuckoo Egg Species"
author: "Ameenat ADERIBIGBE"
format: typst
date: 2026-12-30
---

# Introduction

Measurements such as egg length and breadth can be used to examine differences in egg size and understand patterns of variation within and between bird species.

![Cuckoo Egg](Cuck_egg.jpg)

This project examines the dimensions of cuckoo eggs using a dataset 
containing measurements from 120 eggs belonging to six cuckoo-associated
bird species: **hedge sparrow**, **meadow pipit**, **pied wagtail**, 
**robin**, **tree pipit** and **wren**. The dataset contains 
measurements of egg length and breadth, which are expressed in 
millimetres (mm).

The analysis focuses on exploring the distribution of egg dimensions 
across the six species and determining whether significant differences 
exist in their mean egg length and breadth. Descriptive statistics and 
graphical methods are used to summarise and visualise the data, while 
one-way Analysis of Variance (ANOVA) and post-hoc comparisons are 
applied to investigate differences among species.

# Data Importation

The necessary packages where installed and loaded  using the 
`install.packages()` and the `library()` function. 

The `DAAG package` was installed and loaded into the R environment to access the cuckoo egg dataset. The dataset was then assigned to an object named `cuckoo_tbl` for subsequent analysis.


::: {.cell}

```{.r .cell-code}
options(repos = c(CRAN = "https://cloud.r-project.org"))
install.packages(c("rbibutils", "Rdpack"))
```

::: {.cell-output .cell-output-stdout}

```
package 'rbibutils' successfully unpacked and MD5 sums checked
```


:::

::: {.cell-output .cell-output-stdout}

```
package 'Rdpack' successfully unpacked and MD5 sums checked

The downloaded binary packages are in
	C:\Users\HP\AppData\Local\Temp\RtmpCuDW3g\downloaded_packages
```


:::

```{.r .cell-code}
install.packages("DAAG")
```

::: {.cell-output .cell-output-stdout}

```
package 'DAAG' successfully unpacked and MD5 sums checked

The downloaded binary packages are in
	C:\Users\HP\AppData\Local\Temp\RtmpCuDW3g\downloaded_packages
```


:::

```{.r .cell-code}
library(tidyverse)
library(DAAG)
```
:::

# Data Structure

The dataset contains 120 observations representing individual eggs. The main variables used in this analysis are:

- Length: The length of each egg, measured in millimetres.

- Breadth: The breadth of each egg, measured in millimetres.

- Species: The bird species associated with each egg.

# Data Inspection and Cleaning

The dataset was inspected to understand its structure, variable types and characteristics before analysis. The `id` variable was removed because it served only as an identifier for individual observations and was not required for the statistical analysis. The remaining variables used in the project were `length`, `breadth` and `species`and the dataset was assigned `cck_tbl`

::: {.cell}

```{.r .cell-code}
# Cuckoo Dataset
data("cuckoos")
cuckoo_tbl <- cuckoos

# Data structure
str(cuckoo_tbl)
```

::: {.cell-output .cell-output-stdout}

```
'data.frame':	120 obs. of  4 variables:
 $ length : num  21.7 22.6 20.9 21.6 22.2 22.5 22.2 24.3 22.3 22.6 ...
 $ breadth: num  16.1 17 16.2 16.2 16.9 16.9 17.3 16.8 16.8 17 ...
 $ species: Factor w/ 6 levels "hedge.sparrow",..: 2 2 2 2 2 2 2 2 2 2 ...
 $ id     : num  21 22 23 24 25 26 27 28 29 30 ...
```


:::

```{.r .cell-code}
summary(cuckoo_tbl)
```

::: {.cell-output .cell-output-stdout}

```
     length         breadth               species         id        
 Min.   :19.60   Min.   :15.00   hedge.sparrow:14   Min.   : 21.00  
 1st Qu.:21.90   1st Qu.:16.20   meadow.pipit :45   1st Qu.: 50.75  
 Median :22.35   Median :16.60   pied.wagtail :15   Median : 81.00  
 Mean   :22.45   Mean   :16.55   robin        :16   Mean   :103.88  
 3rd Qu.:23.23   3rd Qu.:17.00   tree.pipit   :15   3rd Qu.:132.75  
 Max.   :25.00   Max.   :17.50   wren         :15   Max.   :238.00  
```


:::

```{.r .cell-code}
head(cuckoo_tbl)
```

::: {.cell-output .cell-output-stdout}

```
  length breadth      species id
1   21.7    16.1 meadow.pipit 21
2   22.6    17.0 meadow.pipit 22
3   20.9    16.2 meadow.pipit 23
4   21.6    16.2 meadow.pipit 24
5   22.2    16.9 meadow.pipit 25
6   22.5    16.9 meadow.pipit 26
```


:::

```{.r .cell-code}
tail(cuckoo_tbl)
```

::: {.cell-output .cell-output-stdout}

```
    length breadth species  id
115   20.9    15.9    wren 233
116   22.0    16.0    wren 234
117   20.0    15.7    wren 235
118   20.8    15.9    wren 236
119   21.2    16.0    wren 237
120   21.0    16.0    wren 238
```


:::

```{.r .cell-code}
#Removing column 'id' from cuckoo dataset
cck_tbl <- cuckoo_tbl |>
  select(-id)
cck_tbl
```

::: {.cell-output .cell-output-stdout}

```
    length breadth       species
1     21.7    16.1  meadow.pipit
2     22.6    17.0  meadow.pipit
3     20.9    16.2  meadow.pipit
4     21.6    16.2  meadow.pipit
5     22.2    16.9  meadow.pipit
6     22.5    16.9  meadow.pipit
7     22.2    17.3  meadow.pipit
8     24.3    16.8  meadow.pipit
9     22.3    16.8  meadow.pipit
10    22.6    17.0  meadow.pipit
11    20.1    16.5  meadow.pipit
12    22.0    16.9  meadow.pipit
13    22.8    16.5  meadow.pipit
14    22.0    17.0  meadow.pipit
15    22.4    17.0  meadow.pipit
16    22.3    16.3  meadow.pipit
17    20.6    16.2  meadow.pipit
18    22.1    16.8  meadow.pipit
19    21.9    17.0  meadow.pipit
20    23.0    16.9  meadow.pipit
21    22.0    17.0  meadow.pipit
22    22.0    17.0  meadow.pipit
23    22.1    17.3  meadow.pipit
24    22.0    16.8  meadow.pipit
25    19.6    15.8  meadow.pipit
26    22.8    17.1  meadow.pipit
27    22.0    16.9  meadow.pipit
28    23.4    16.4  meadow.pipit
29    23.8    16.4  meadow.pipit
30    23.3    16.8  meadow.pipit
31    22.5    17.1  meadow.pipit
32    22.3    17.0  meadow.pipit
33    21.9    17.1  meadow.pipit
34    22.0    17.2  meadow.pipit
35    21.7    16.2  meadow.pipit
36    23.3    16.7  meadow.pipit
37    22.2    16.8  meadow.pipit
38    22.3    16.2  meadow.pipit
39    22.8    16.4  meadow.pipit
40    22.9    17.2  meadow.pipit
41    23.7    17.0  meadow.pipit
42    22.0    17.2  meadow.pipit
43    21.9    17.0  meadow.pipit
44    22.2    16.2  meadow.pipit
45    24.4    16.2  meadow.pipit
46    22.7    16.3    tree.pipit
47    23.3    16.6    tree.pipit
48    24.0    17.0    tree.pipit
49    23.6    16.9    tree.pipit
50    22.1    16.3    tree.pipit
51    21.8    16.7    tree.pipit
52    21.1    16.5    tree.pipit
53    23.4    16.2    tree.pipit
54    23.8    16.3    tree.pipit
55    23.3    16.7    tree.pipit
56    24.0    17.5    tree.pipit
57    23.5    17.3    tree.pipit
58    23.2    16.4    tree.pipit
59    24.0    17.3    tree.pipit
60    22.4    16.0    tree.pipit
61    22.0    17.0 hedge.sparrow
62    23.9    16.9 hedge.sparrow
63    20.9    15.8 hedge.sparrow
64    23.8    17.3 hedge.sparrow
65    25.0    17.5 hedge.sparrow
66    24.0    17.5 hedge.sparrow
67    21.7    16.2 hedge.sparrow
68    23.8    16.5 hedge.sparrow
69    22.8    16.2 hedge.sparrow
70    23.1    17.1 hedge.sparrow
71    23.1    16.1 hedge.sparrow
72    23.5    16.9 hedge.sparrow
73    23.0    16.7 hedge.sparrow
74    23.0    17.0 hedge.sparrow
75    21.8    16.0         robin
76    23.0    15.9         robin
77    23.3    17.1         robin
78    22.4    16.6         robin
79    22.4    16.9         robin
80    23.0    16.1         robin
81    23.0    17.2         robin
82    23.0    16.2         robin
83    23.9    16.9         robin
84    22.3    15.2         robin
85    22.0    16.3         robin
86    22.6    17.0         robin
87    22.0    16.0         robin
88    22.1    16.4         robin
89    21.1    16.4         robin
90    23.0    17.0         robin
91    23.0    16.3  pied.wagtail
92    23.4    16.7  pied.wagtail
93    24.0    17.0  pied.wagtail
94    23.3    16.3  pied.wagtail
95    23.1    16.7  pied.wagtail
96    22.4    16.5  pied.wagtail
97    21.8    16.0  pied.wagtail
98    21.8    16.0  pied.wagtail
99    24.9    16.8  pied.wagtail
100   24.0    15.8  pied.wagtail
101   22.1    16.2  pied.wagtail
102   21.0    17.1  pied.wagtail
103   22.6    16.0  pied.wagtail
104   21.9    16.9  pied.wagtail
105   24.0    17.2  pied.wagtail
106   19.8    15.0          wren
107   22.1    16.0          wren
108   21.5    16.2          wren
109   20.9    15.7          wren
110   22.0    16.2          wren
111   21.0    15.5          wren
112   22.3    16.0          wren
113   21.0    15.9          wren
114   20.3    15.5          wren
115   20.9    15.9          wren
116   22.0    16.0          wren
117   20.0    15.7          wren
118   20.8    15.9          wren
119   21.2    16.0          wren
120   21.0    16.0          wren
```


:::
:::



The length and breadth variables were retained as numerical 
measurements, while species was treated as a categorical variable. The 
prepared dataset was subsequently used for descriptive statistical 
analysis, graphical exploration and inferential statistical testing.

# Data Analysis
## Descriptive Statistics


Descriptive statistical analysis was conducted to summarise the 
dimensions of the 120 cuckoo eggs  at **individual and species 
levels**. 


::: {.cell}

```{.r .cell-code}
#Frequency of egg by species
cck_tbl |>
  count(species)
```

::: {.cell-output .cell-output-stdout}

```
        species  n
1 hedge.sparrow 14
2  meadow.pipit 45
3  pied.wagtail 15
4         robin 16
5    tree.pipit 15
6          wren 15
```


:::
:::


The mean values represented the average egg length and breadth, while the minimum and maximum values indicated the range of measurements recorded. Standard deviation was used to examine the degree of variation in egg dimensions. The function used are `mean()`, `min()`, `max()` and `sd()`. For all the 120 egg species sampled, the average length and breadth estimated is **22.45mm** and **16.55mm** respectively. 


::: {.cell}

```{.r .cell-code}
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
```

::: {.cell-output .cell-output-stdout}

```
  mean_length mean_breadth minimum_length maximum_length minimum_breadth
1       22.45     16.55167           19.6             25              15
  maximum_breadth   sd_len     sd_br
1            17.5 1.069909 0.5193699
```


:::
:::


At species level, hedge sparrow has the highest mean egg length **(23.11 mm)**, closely followed by tree pipit **(23.08 mm)**, while Wren had the lowest mean egg length **(21.12 mm)**. Similarly with the egg breadth, hedge sparrow had the highest mean **(16.76 mm)**, followed by meadow pipit **(16.74 mm)** and Wren had the lowest **(15.83 mm)**.

Pied wagtail had the highest standard deviation for egg length 
**(1.07 mm)**, whereas robin had the highest standard deviation 
for egg breadth **(0.55 mm)**.


::: {.cell}

```{.r .cell-code}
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
```

::: {.cell-output .cell-output-stdout}

```
        species mean_length mean_breadth minimum_length maximun_length
1  meadow.pipit    22.29333     16.74000           19.6           24.4
2    tree.pipit    23.08000     16.66667           21.1           24.0
3 hedge.sparrow    23.11429     16.76429           20.9           25.0
4         robin    22.55625     16.45000           21.1           23.9
5  pied.wagtail    22.88667     16.50000           21.0           24.9
6          wren    21.12000     15.83333           19.8           22.3
  minimum_breadth maximun_breadth sd_length sd_breadth
1            15.8            17.3 0.9195849  0.3834058
2            16.0            17.5 0.8800974  0.4498677
3            15.8            17.5 1.0494373  0.5343683
4            15.2            17.2 0.6821229  0.5477226
5            15.8            17.2 1.0722917  0.4503967
6            15.0            16.2 0.7542262  0.3132016
```


:::
:::


# Data Visualization

The `ggplot()` function  was used to create the visualisations. Four graphical methods were used to explore the cuckoo egg dataset:

1. **Column Chart:** `geom_col()` was used to compare the average egg length across the six species. The `summarise()` function calculated the mean egg length for each species, while `labs()` and `theme_classic()` were used to customise the chart.

2. **Bar Chart:** `geom_bar()` was used to display the frequency of egg observations across the six species. 

3. **Boxplot:** `geom_boxplot()` was used to visualise the distribution of egg breadth measurements across the six species. It provides a graphical summary of the median, interquartile range, spread and potential outliers.

4. **Scatterplot:** `geom_point()` was used to examine the relationship between egg length and breadth. The `geom_smooth()` function, with `method = "lm"`, added a fitted linear regression line to show the general linear trend between the two measurements.

## Frequency Distribution of Cuckoo Egg Species
The bar chart illustrates the average egg length (in millimeters) across six bird species.


::: {.cell}

```{.r .cell-code}
cck_tbl |>
  ggplot(aes(species)
         ) +
  geom_bar(fill = "lightgreen") +
  labs(
    x = "Species",
    y = "Frequency",
    title = "Distribution of Cuckoo Egg Species",
    caption = "Designed by: Ameenat| Data Source: DAGG Package in R"
  ) + 
  theme_classic()
```

::: {.cell-output-display}
![Frequency Distribution of Cuckoo Egg Species](Ameenat_r_for_research_capstone_project_files/figure-typst/unnamed-chunk-6-1.svg)
:::
:::


## Distribution of Length Across the Cuckoo Egg Species

The boxplot illustrates the distribution of cuckoo egg length (in millimeters) across the six host species. It revealed the spread and outliers that were hidden by averages.


::: {.cell}

```{.r .cell-code}
cck_tbl |>
ggplot(aes(species, length)) +
geom_boxplot(fill = 'tomato',
            colour = "black") +
labs(
  x = "Species",
  y = "Length (mm)",
  title = "Distribution of Length for Cuckoo Egg Species",
caption = "Designed by: Ameenat| Data Source: DAGG Package in R") +
  theme_classic()
```

::: {.cell-output-display}
![Boxplot of Length Distribution of Cuckoo Egg Species](Ameenat_r_for_research_capstone_project_files/figure-typst/unnamed-chunk-7-1.svg)
:::
:::


## Average Breadth Distribution of Cuckoo Egg Species

The bar chart shows the average egg breadth (in millimeters) across the six host species, which remains very consistent  between approximately 16 mm and 17 mm.


::: {.cell}

```{.r .cell-code}
cck_tbl |>
summarise(
  .by = species,
  avg_breadth = mean(breadth)) |>
ggplot(
    mapping = aes(
    x = species,
    y = avg_breadth
    )
   ) + 
geom_col(fill = "lightblue") +
labs(
  x = "Species",
  y = "Average breadth (mm)",
  title = "Average Breadth Across Cuckoo Egg Species",
  caption = "Designed by: Ameenat| Data Source: DAGG Package in R"
    ) +
theme_classic()
```

::: {.cell-output-display}
![Average Breadth Distribution - barchart](Ameenat_r_for_research_capstone_project_files/figure-typst/unnamed-chunk-8-1.svg)
:::
:::



## Association between Length and Breadth of Cuckoo Egg Species

The scatter plot shows a moderate positive linear association between cuckoo egg length and breadth (in millimeters), indicated by the upward-sloping trend line.

::: {.cell}

```{.r .cell-code}
cuckoo_tbl |> 
  ggplot(aes(length, breadth)) +
  geom_point( col = "blue" ) + 
  geom_smooth( se = FALSE, 
              col = "gold",               
              method = "lm", formula = y ~ x ) + 
  labs( x = "Length (mm)",
        y = "Breadth (mm)",
        title = "Association between length and breadth of Cuckoo eggs", 
        subtitle = "Length and breadth show a positive association in these data.",
        caption = "Designed by: Ameenat| Data Source: DAGG Package in R") + 
  theme_light()
```

::: {.cell-output-display}
![Association between length and breadth of  Cuckoo Egg Species](Ameenat_r_for_research_capstone_project_files/figure-typst/unnamed-chunk-9-1.svg)
:::
:::


# Inferential Analysis
## Part 1: Difference in breadth of eggs laid by the bird species.

A one-way Analysis of Variance (ANOVA) using the `aov()` function was conducted to determine whether mean egg breadth differed significantly among the six cuckoo species. 


::: {.cell}

```{.r .cell-code}
Anova_breath <- aov(breadth ~ species,
                    data = cck_tbl)
summary(Anova_breath)
```

::: {.cell-output .cell-output-stdout}

```
             Df Sum Sq Mean Sq F value   Pr(>F)    
species       5  10.37  2.0746   10.88 1.41e-08 ***
Residuals   114  21.73  0.1906                     
---
Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```


:::
:::


The results revealed a statistically significant difference in mean egg breadth 
among the species (F(5, 114) = 10.88, p < 0.001). Since the p-value was below the
0.05 significance level, the null hypothesis was rejected. 

The Posthoc test was carried using the `TukeyC()`after installing the package `TukeyC`

::: {.cell}

```{.r .cell-code}
install.packages("TukeyC")
```

::: {.cell-output .cell-output-stdout}

```
package 'TukeyC' successfully unpacked and MD5 sums checked

The downloaded binary packages are in
	C:\Users\HP\AppData\Local\Temp\RtmpCuDW3g\downloaded_packages
```


:::
:::



::: {.cell}

```{.r .cell-code}
TukeyC::TukeyC(Anova_breath)
```

::: {.cell-output .cell-output-stdout}

```
Results
              Means G1 G2
hedge.sparrow 16.76  a   
meadow.pipit  16.74  a   
tree.pipit    16.67  a   
pied.wagtail  16.50  a   
robin         16.45  a   
wren          15.83     b

Sig.level
 0.05

Diff_Prob
              hedge.sparrow meadow.pipit tree.pipit pied.wagtail robin  wren
hedge.sparrow         0.000        0.024      0.098        0.264 0.314 0.931
meadow.pipit          1.000        0.000      0.073        0.240 0.290 0.907
tree.pipit            0.991        0.993      0.000        0.167 0.217 0.833
pied.wagtail          0.581        0.442      0.901        0.000 0.050 0.667
robin                 0.368        0.210      0.738        1.000 0.000 0.617
wren                  0.000        0.000      0.000        0.001 0.002 0.000

MSD
              hedge.sparrow meadow.pipit tree.pipit pied.wagtail robin  wren
hedge.sparrow         0.000        0.387      0.470        0.470 0.463 0.470
meadow.pipit          0.387        0.000      0.377        0.377 0.368 0.377
tree.pipit            0.470        0.377      0.000        0.462 0.455 0.462
pied.wagtail          0.470        0.377      0.462        0.000 0.455 0.462
robin                 0.463        0.368      0.455        0.455 0.000 0.455
wren                  0.470        0.377      0.462        0.462 0.455 0.000
```


:::
:::

The results show that hedge sparrow, meadow pipit, tree pipit, pied wagtail and 
robin belong to the same group (a). This indicates that there are no 
statistically significant differences in their mean egg breadth. However, wren 
belongs to a separate group (b), indicating that its mean egg 
breadth is significantly different from that of the other five species. 

## Part 2: Difference in length of eggs laid by the bird species.

This is done similarly with the differnce in breadth

::: {.cell}

```{.r .cell-code}
Anova_length <- aov(length ~ species,
                    data = cck_tbl)
summary(Anova_length)
```

::: {.cell-output .cell-output-stdout}

```
             Df Sum Sq Mean Sq F value   Pr(>F)    
species       5  42.81   8.562   10.45 2.85e-08 ***
Residuals   114  93.41   0.819                     
---
Signif. codes:  0 '***' 0.001 '**' 0.01 '*' 0.05 '.' 0.1 ' ' 1
```


:::

```{.r .cell-code}
TukeyC::TukeyC(Anova_length)
```

::: {.cell-output .cell-output-stdout}

```
Results
              Means G1 G2 G3
hedge.sparrow 23.11  a      
tree.pipit    23.08  a      
pied.wagtail  22.89  a  b   
robin         22.56  a  b   
meadow.pipit  22.29     b   
wren          21.12        c

Sig.level
 0.05

Diff_Prob
              hedge.sparrow tree.pipit pied.wagtail robin meadow.pipit  wren
hedge.sparrow         0.000      0.034        0.228 0.558        0.821 1.994
tree.pipit            1.000      0.000        0.193 0.524        0.787 1.960
pied.wagtail          0.984      0.992        0.000 0.330        0.593 1.767
robin                 0.545      0.594        0.912 0.000        0.263 1.436
meadow.pipit          0.042      0.048        0.247 0.918        0.000 1.173
wren                  0.000      0.000        0.000 0.000        0.000 0.000

MSD
              hedge.sparrow tree.pipit pied.wagtail robin meadow.pipit  wren
hedge.sparrow         0.000      0.975        0.975 0.960        0.803 0.975
tree.pipit            0.975      0.000        0.958 0.943        0.782 0.958
pied.wagtail          0.975      0.958        0.000 0.943        0.782 0.958
robin                 0.960      0.943        0.943 0.000        0.764 0.943
meadow.pipit          0.803      0.782        0.782 0.764        0.000 0.782
wren                  0.975      0.958        0.958 0.943        0.782 0.000
```


:::
:::


Hedge sparrow and tree pipit belonged to group (a), while meadow pipit belonged 
to group (b). Pied wagtail and robin shared both groups (a) and (b), indicating 
that their mean egg lengths were not significantly different from the species in 
either group. Wren belonged exclusively to group (c), indicating a significant 
difference in mean egg length compared with all the other species.


# Conclusion

The analysis revealed significant differences in egg length and breadth among the
six cuckoo-associated bird species. Wren consistently recorded the lowest mean 
values for both dimensions, indicating that its eggs were generally smaller than 
those of the other species. The descriptive statistics and graphical exploration 
also showed variations in egg dimensions and the number of observations across 
species. Overall, the findings demonstrate that egg dimensions vary among the 
species, although the breadth analysis should be interpreted with some caution due to the departure from normality observed in its residuals.


::: {#refs}
:::
