linFit <- lm(density ~ alcohol, data = training)
predictedDensity <- predict(linFit, newdata=testing)

correlationDensity <- cor(testing$density, predictedDensity)
rSquaredDensity <- correlationDensity^2


cat("Correlation:", correlationDensity, "\n")
cat("R-squared:", rSquaredDensity, "\n")