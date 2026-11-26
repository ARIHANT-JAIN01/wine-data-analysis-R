model = density ~ fixed.acidity + volatile.acidity + residual.sugar + alcohol + sulphates

back_tune <- train(
  model,
  data = training,
  method = "leapBackward",
  tuneLength = 5,
  preProc = c('scale', 'center'),
  trControl = ctrl
)

back_tune
plot(back_tune)