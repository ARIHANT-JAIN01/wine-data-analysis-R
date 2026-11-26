qualityFit <- lm(quality ~ alcohol, data = training)
predictedQuality <- predict(qualityFit, newdata=testing)
predictedQualityRounded <- round(predictedQuality)
correlationQuality <- cor(testing$quality, predictedQualityRounded)
rSquaredQuality <- correlationQuality^2
cat("Correlation:", correlationQuality, "\n")
cat("R-squared:", rSquaredQuality, "\n")