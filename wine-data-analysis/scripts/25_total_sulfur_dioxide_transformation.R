if (all(wine.df$`total.sulfur.dioxide` > 0)) {
  wine.df$`total.sulfur.dioxide` <- log(wine.df$`total.sulfur.dioxide`)
} else {
  stop("Log transformation requires all values to be positive.")
}
mu_transformed <- mean(wine.df$`total.sulfur.dioxide`, na.rm = TRUE)
sigma_transformed <- sd(wine.df$`total.sulfur.dioxide`, na.rm = TRUE)
cat(sprintf("Transformed mu total sulfur dioxide: %f, sigma total sulfur dioxide: %f\n", mu_transformed, sigma_transformed))