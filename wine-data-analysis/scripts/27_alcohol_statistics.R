### alcohol
mu <- mean(wine.df$`alcohol`, na.rm = TRUE)
sigma <- sd(wine.df$`alcohol`, na.rm = TRUE)
cat(sprintf("mu alcohol: %f, sigmaalcohol: %f\n", mu, sigma))