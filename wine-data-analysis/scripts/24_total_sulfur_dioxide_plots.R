par(mfrow = c(1, 2))
ggplot(wine.df, aes(x = `total.sulfur.dioxide`)) +
  geom_histogram(aes(y = ..density..), binwidth = 0.5, fill = "orange", color = "black") +
  stat_function(fun = dnorm, args = list(mean = mu, sd = sigma), color = "darkred") +
  ggtitle("Total Sulfur Dioxide Distplot") +
  theme(plot.title = element_text(color = "darkred"))
qqPlot(wine.df$`total.sulfur.dioxide`, main = "Q-Q Plot for Total Sulfur Dioxide")