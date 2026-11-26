xgb_tune <- train(
  model,
  data = training,
  method = "xgbTree",
  preProc = c('scale', 'center'),
  verbosity = 0,
  trControl = ctrl
)

test_results$xgb <- predict(xgb_tune, testing)

postResample(pred = test_results$xgb,  obs = test_results$density)