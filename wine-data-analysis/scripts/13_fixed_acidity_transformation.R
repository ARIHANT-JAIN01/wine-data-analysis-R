# Log Transformation
if (all(wine.df$`fixed.acidity` > 0)) {
  wine.df$`fixed.acidity` <- log(wine.df$`fixed.acidity`)
} else {
  stop("Log transformation requires all values to be positive.")
}

mu_transformed <- mean(wine.df$`fixed.acidity`, na.rm = TRUE)
sigma_transformed <- sd(wine.df$`fixed.acidity`, na.rm = TRUE)

cat(sprintf("Transformed mu fixed.acidity: %f, sigma fixed.acidity: %f\n", mu_transformed, sigma_transformed))