library(ggplot2)
library(lmtest)

ggplot(wine.df, aes(x = alcohol, y = quality, color = type)) +
  geom_point() +
  labs(x = "Alcohol", y = "Quality")