if (all(wine.df$`alcohol` > 0)) {
  wine.df$`alcohol` <- log(wine.df$`alcohol`)
} else {
  stop("Log transformation requires all values to be positive.")
}
mu_transformed <- mean(wine.df$`alcohol`, na.rm = TRUE)
sigma_transformed <- sd(wine.df$`alcohol`, na.rm = TRUE)
cat(sprintf("Transformed mu alcohol: %f, sigma alcohol: %f\n", mu_transformed, sigma_transformed))