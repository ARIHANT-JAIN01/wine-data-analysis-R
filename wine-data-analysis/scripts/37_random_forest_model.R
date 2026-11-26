train_data <- as.data.frame(train_data)
test_data <- as.data.frame(test_data)

unique_quality_levels <- sort(unique(balanced_data$quality))
train_data$quality <- factor(train_data$quality, levels = unique_quality_levels)
test_data$quality <- factor(test_data$quality, levels = unique_quality_levels)


rf_model <- randomForest(quality ~ ., data = train_data, ntree = 500)
rf_pred <- predict(rf_model, test_data)
rf_pred <- factor(rf_pred, levels = unique_quality_levels)


conf_matrix <- confusionMatrix(rf_pred, test_data$quality)
print(conf_matrix)
fitControl <- trainControl(method = "cv", number = 5)  # 5-fold cross-validation
cv_rf_model <- train(quality ~ ., data = train_data, method = "rf", trControl = fitControl, tuneLength = 5)
print(cv_rf_model)