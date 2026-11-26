par(mfrow = c(1, 2))
ggplot(wine.df, aes(x = `alcohol`)) +
  geom_histogram(aes(y = ..density..), binwidth = 0.5, fill = "orange", color = "black") +
  stat_function(fun = dnorm, args = list(mean = mu, sd = sigma), color = "darkred") +
  ggtitle("Alcohol Distplot") +
  theme(plot.title = element_text(color = "darkred"))
qqPlot(wine.df$`alcohol`, main = "Q-Q Plot for Alcohol")