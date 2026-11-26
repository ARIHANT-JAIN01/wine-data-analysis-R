ridge_grid <- expand.grid(lambda = seq(0, .1, length = 100))


ridge_tune <- train(
  model,
  data = training,
  method = 'ridge',
  tuneGrid = ridge_grid,
  preProc = c('scale', 'center'),
  trControl = ctrl
)
plot(ridge_tune)


ridge_tune$bestTune

test_results$ridge <- predict(ridge_tune, testing)

postResample(pred = test_results$ridge,  obs = test_results$density)