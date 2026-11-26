linFit <- lm(quality ~ alcohol + volatile.acidity + chlorides + free.sulfur.dioxide + total.sulfur.dioxide + density + pH + sulphates, data = training)
summary(linFit)