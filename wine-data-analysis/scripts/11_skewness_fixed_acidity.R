# Skewness Correction

library(MASS)
library(car)

### fixed acidity
mu <- mean(wine.df$`fixed.acidity`, na.rm = TRUE)
sigma <- sd(wine.df$`fixed.acidity`, na.rm = TRUE)

cat(sprintf("mu fixed acidity: %f, sigma fixed acidity: %f\n", mu, sigma))