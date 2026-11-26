tuneGrid <- expand.grid(mtry = 2:5)

rf_tune <- train(
  model,
  data = training,
  method = "rf",
  preProc = c('scale', 'center'),
  trControl = ctrl,
  ntree = 100,
  tuneGrid = tuneGrid,
  importance = TRUE
)

plot(rf_tune)
test_results$rf <- predict(rf_tune, testing)
performance <-
  postResample(pred = test_results$rf, obs = testing$density)


print(performance)

var_imp <- varImp(rf_tune, scale = TRUE)
plot(var_imp, main = "Scaled Variable Importance")