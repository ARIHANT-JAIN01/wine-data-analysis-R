for_tune <- train(
  model,
  data = training,
  method = "leapForward",
  tuneLength = 10,
  preProc = c('scale', 'center'),
  trControl = ctrl
)

for_tune
plot(for_tune)