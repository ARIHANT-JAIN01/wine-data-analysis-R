### free sulfur dioxide
mu <- mean(wine.df$`free.sulfur.dioxide`, na.rm = TRUE)
sigma <- sd(wine.df$`free.sulfur.dioxide`, na.rm = TRUE)

cat(sprintf("mu free sulfur dioxide: %f, sigma free sulfur dioxide: %f\n", mu, sigma))