par(mfrow = c(1, 2))

ggplot(wine.df, aes(x = `residual.sugar`)) +
  geom_histogram(aes(y = ..density..), binwidth = 0.5, fill = "orange", color = "black") +
  stat_function(fun = dnorm, args = list(mean = mu_transformed, sd = sigma_transformed), color = "darkred") +
  ggtitle("Transformed Residual Sugar Distplot") +
  theme(plot.title = element_text(color = "darkred"))

qqPlot(wine.df$`residual.sugar`, main = "Q-Q Plot for Transformed Residual Sugar")