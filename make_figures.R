# Rebuild the main chart from each lesson as a PNG in the figures/ folder.
# Run from the repository folder:  Rscript make_figures.R
# Uses only base R and the built-in iris and mtcars data sets.

dir.create("figures", showWarnings = FALSE)
save_png <- function(name, draw, width = 800, height = 600) {
  png(file.path("figures", name), width = width, height = height)
  on.exit(dev.off())
  draw()
  message("saved figures/", name)
}

# Lesson 1: scatter plot matrix of iris
save_png("lesson1_iris_pairs.png", function() {
  plot(iris, col = c("#cc0000", "#2e7d32", "#1565c0")[iris$Species], pch = 19,
       main = "Iris: every pair of measurements")
})

# Lesson 3: petal length vs width, and the normal curve
save_png("lesson3_petal_scatter.png", function() {
  plot(iris$Petal.Length, iris$Petal.Width, col = "#cc0000", pch = 19,
       main = "Iris: Petal Length vs. Petal Width", xlab = "Petal Length", ylab = "Petal Width")
})
save_png("lesson3_normal_curve.png", function() {
  plot(dnorm, -3, +3, col = "#cc0000", lwd = 5,
       main = "Standard Normal Distribution", xlab = "z-scores", ylab = "Density")
})

# Lesson 4: bar chart of cars by number of cylinders
save_png("lesson4_cylinders_bar.png", function() {
  barplot(table(mtcars$cyl), col = "#1565c0",
          main = "Cars by number of cylinders", xlab = "Cylinders", ylab = "Number of cars")
})

# Lesson 5: petal width histogram for each species
save_png("lesson5_petal_width_by_species.png", height = 900, draw = function() {
  par(mfrow = c(3, 1))
  colours <- c(setosa = "red", versicolor = "purple", virginica = "blue")
  for (sp in names(colours)) {
    hist(iris$Petal.Width[iris$Species == sp], xlim = c(0, 3), breaks = 9,
         main = paste("Petal Width for", tools::toTitleCase(sp)), xlab = "", col = colours[[sp]])
  }
})

# Lesson 6: miles per gallon against car weight, with a trend line
save_png("lesson6_mpg_vs_weight.png", function() {
  plot(mtcars$wt, mtcars$mpg, pch = 19, cex = 1.5, col = "#cc0000",
       main = "MPG as a Function of Weight of Cars", xlab = "Weight (in 1000 pounds)", ylab = "MPG")
  abline(lm(mpg ~ wt, data = mtcars), lwd = 2)
})
