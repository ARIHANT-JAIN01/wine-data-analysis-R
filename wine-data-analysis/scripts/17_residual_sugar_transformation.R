# Log Transformation
if (all(wine.df$`residual.sugar` > 0)) {
  wine.df$`residual.sugar` <- log(wine.df$`residual.sugar`)
} else {
  stop("Log transformation requires all values to be positive.")
}

mu_transformed <- mean(wine.df$`residual.sugar`, na.rm = TRUE)
sigma_transformed <- sd(wine.df$`residual.sugar`, na.rm = TRUE)

cat(sprintf("Transformed mu residual sugar: %f, sigma residual sugar: %f\n", mu_transformed, sigma_transformed))