### total sulfur dioxide
mu <- mean(wine.df$`total.sulfur.dioxide`, na.rm = TRUE)
sigma <- sd(wine.df$`total.sulfur.dioxide`, na.rm = TRUE)
cat(sprintf("mu total sulfur dioxide: %f, sigma total sulfur dioxide: %f\n", mu, sigma))