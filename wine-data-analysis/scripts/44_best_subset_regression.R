linFitQuality <- lm(density ~ fixed.acidity + volatile.acidity + citric.acid + residual.sugar + chlorides + free.sulfur.dioxide + total.sulfur.dioxide + alcohol + pH + sulphates + quality + type, data = training)


ols_step_best_subset(linFitQuality)

names(training)