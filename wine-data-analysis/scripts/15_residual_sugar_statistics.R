### residual sugar
mu <- mean(wine.df$`residual.sugar`, na.rm = TRUE)
sigma <- sd(wine.df$`residual.sugar`, na.rm = TRUE)

cat(sprintf("mu residual sugar: %f, sigma residual sugar: %f\n", mu, sigma))