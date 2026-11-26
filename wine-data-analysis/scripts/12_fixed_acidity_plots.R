ggplot(wine.df, aes(x = `fixed.acidity`)) +
  geom_histogram(aes(y = ..density..), binwidth = 0.5, fill = "orange", color = "black") +
  stat_function(fun = dnorm, args = list(mean = mu, sd = sigma), color = "darkred") +
  ggtitle("fixed acidity Distplot") +
  theme(plot.title = element_text(color = "darkred"))

qqPlot(wine.df$`fixed.acidity`, main = "Q-Q Plot for fixed acidity")