lasso_grid <- expand.grid(fraction = seq(.01, 1, length = 100))

lasso_tune <- train(
  model,
  data = training,
  method = 'lasso',
  preProc = c('scale', 'center'),
  tuneGrid = lasso_grid,
  trControl = ctrl
)
plot(lasso_tune)

lasso_tune$bestTune

test_results$lasso <- predict(lasso_tune, testing)
postResample(pred = test_results$lasso,  obs = test_results$density)