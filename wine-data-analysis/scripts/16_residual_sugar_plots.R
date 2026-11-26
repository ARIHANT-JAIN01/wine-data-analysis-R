par(mfrow = c(1, 2))

ggplot(wine.df, aes(x = `residual.sugar`)) +
  geom_histogram(aes(y = ..density..), binwidth = 0.5, fill = "orange", color = "black") +
  stat_function(fun = dnorm, args = list(mean = mu, sd = sigma), color = "darkred") +
  ggtitle("Residual Sugar Distplot") +
  theme(plot.title = element_text(color = "darkred"))

qqPlot(wine.df$`residual.sugar`, main = "Q-Q Plot for Residual Sugar")