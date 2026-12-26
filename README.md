# R programming in practice

My notes and scripts from learning R in RStudio, following the free "R: An Introduction" course (datalab.cc, on freeCodeCamp).
R is a free, open-source language for statistics and data science, with thousands of add-on packages.

## Lessons

| # | Lesson | Script | What you learn |
| --- | --- | --- | --- |
| 1 | Getting started | [1_InstallingR.R](free%20code%20camp/1_InstallingR.R) | Load the built-in `iris` data, `head()`, `summary()`, `plot()` |
| 2 | Packages | [2_Packages.R](free%20code%20camp/Lesson02/2_Packages.R) | Install and load add-ons with `pacman::p_load()` |
| 3 | Plotting | [3_Plot.R](free%20code%20camp/Lesson3/3_Plot.R) | `plot()` for categories, numbers, pairs and formulas such as `dnorm` |
| 4 | Bar charts | [4.BarCharts.R](free%20code%20camp/Lesson4/4.BarCharts.R) | Why `barplot()` needs a `table()` of counts first |
| 5 | Histograms | [5.Histograms.R](free%20code%20camp/Lesson%2005/5.Histograms.R) | `hist()`, and one histogram per group with `par(mfrow = ...)` |
| 6 | Scatter plots | [6.Scatterplots.R](free%20code%20camp/Lesson%2006/6.Scatterplots.R) | `plot(x, y)` with colours, point shapes and titles |

## What the charts look like

`make_figures.R` rebuilds the main chart from each lesson into the [figures](figures) folder.

| Petal width by species (lesson 5) | Fuel use vs. car weight (lesson 6) |
| --- | --- |
| ![Petal width histograms for the three iris species](figures/lesson5_petal_width_by_species.png) | ![Miles per gallon against car weight with a trend line](figures/lesson6_mpg_vs_weight.png) |

The lesson 6 chart adds a trend line: each extra 1,000 pounds of weight costs about 5.3 miles per gallon (R² = 0.75).

## Run it

Install [R](https://cran.r-project.org/) and, if you like, [RStudio](https://posit.co/download/rstudio-desktop/).
Open a lesson script in RStudio and run it line by line, or run it all at once:

```bash
Rscript "free code camp/Lesson3/3_Plot.R"
Rscript make_figures.R
```

Lessons 1 and 3–6 only use base R. Lesson 2 installs packages from CRAN the first time.

## My certificate

I completed a Coursera course in R programming: [view the certificate](https://www.coursera.org/account/accomplishments/certificate/PWVRULESDWLA).

![Coursera certificate](certificate.png)
