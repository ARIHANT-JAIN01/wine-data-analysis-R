neighbors_grid <- expand.grid(k = seq(1, 20, by = 1))


knn_tune <- train(
  model,
  data = training,
  method = "knn",
  preProc = c('scale', 'center'),
  tuneGrid = neighbors_grid,
  trControl = ctrl
)


plot(knn_tune)


test_results$knn <- predict(knn_tune, testing)
performance <-
  postResample(pred = test_results$knn, obs = testing$density)


print(performance)