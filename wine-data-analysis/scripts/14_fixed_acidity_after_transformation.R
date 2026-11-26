# after transformation
par(mfrow = c(1, 2))

ggplot(wine.df, aes(x = `fixed.acidity`)) +
  geom_histogram(aes(y = ..density..), binwidth = 0.5, fill = "orange", color = "black") +
  stat_function(fun = dnorm, args = list(mean = mu_transformed, sd = sigma_transformed), color = "darkred") +
  ggtitle("Transformed fixed acidity Distplot") +
  theme(plot.title = element_text(color = "darkred"))

qqPlot(wine.df$`fixed.acidity`, main = "Q-Q Plot for Transformed fixed acidity")