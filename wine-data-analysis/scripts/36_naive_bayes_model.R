nb_model <- naiveBayes(quality ~ ., data = train_data)
nb_pred <- predict(nb_model, test_data[-ncol(test_data)])
nb_accuracy <- sum(nb_pred == test_data$quality) / nrow(test_data)
print(paste("Naive Bayes accuracy:", nb_accuracy))

library(caret)

train_data$quality <- as.factor(train_data$quality)
control <- trainControl(method = "cv", number = 10)
cv_naive_bayes_model <- train(quality ~ ., data = train_data, method = "naive_bayes", trControl = control)
print(cv_naive_bayes_model)