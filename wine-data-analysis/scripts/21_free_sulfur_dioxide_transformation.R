if (all(wine.df$`free.sulfur.dioxide` > 0)) {
  wine.df$`free.sulfur.dioxide` <- log(wine.df$`free.sulfur.dioxide`)
} else {
  stop("Log transformation requires all values to be positive.")
}
mu_transformed <- mean(wine.df$`free.sulfur.dioxide`, na.rm = TRUE)
sigma_transformed <- sd(wine.df$`free.sulfur.dioxide`, na.rm = TRUE)
cat(sprintf("Transformed mu free sulfur dioxide: %f, sigma free sulfur dioxide: %f\n", mu_transformed, sigma_transformed))