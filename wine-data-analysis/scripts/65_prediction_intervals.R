noise = error[1:100]


lwr = yhat[101:length(yhat)] + quantile(noise, 0.05, na.rm = TRUE)
upr = yhat[101:length(yhat)] + quantile(noise, 0.95, na.rm = TRUE)

predictions = data.frame(
  real = y[101:length(y)],
  fit = yhat[101:length(yhat)],
  lwr = lwr,
  upr = upr
)


predictions = predictions %>% mutate(out = factor(if_else(real < lwr |
                                                            real > upr, "Outside", "Inside")))


ggplot(predictions, aes(x = fit, y = real)) +
  geom_point(aes(color = out)) + theme(legend.position = "none") +
  geom_ribbon(aes(ymin = lwr, ymax = upr), alpha = 0.3) +
  labs(title = "Prediction intervals", x = "Predicted density", y = "Actual density")