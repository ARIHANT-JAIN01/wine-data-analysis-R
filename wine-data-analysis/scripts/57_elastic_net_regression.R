lambda_seq <- exp(seq(log(0.001), log(0.1), length.out = 100))
elastic_grid <-
  expand.grid(alpha = seq(0, 1, length.out = 10), lambda = lambda_seq)

glmnet_tune <- train(
  model,
  data = training,
  method = 'glmnet',
  preProc = c('scale', 'center'),
  tuneGrid = elastic_grid,
  trControl = ctrl
)

plot(glmnet_tune)
print(glmnet_tune$bestTune)

test_results$glmnet <- predict(glmnet_tune, testing)
performance <-
  postResample(pred = test_results$glmnet, obs = testing$density)


print(performance)