qplot(test_results$bw, test_results$density) +
  labs(title = "Backward Regression Observed VS Predicted", x = "Predicted", y =
         "Observed") +
  geom_abline(intercept = 0,
              slope = 1,
              colour = "hotpink") +
  theme_bw()
