model = density ~ fixed.acidity + volatile.acidity + citric.acid + residual.sugar +
  free.sulfur.dioxide + alcohol + pH + sulphates + quality + type

benchFitQuality <- lm(density ~ ., data = training)

predictionsQuality <- predict(benchFitQuality, newdata = testing)

corQualitySquared <- cor(testing$density, predictionsQuality) ^ 2
corQualitySquared

RMSEQuality <- sqrt(mean((predictionsQuality - testing$density) ^ 2))
RMSEQuality