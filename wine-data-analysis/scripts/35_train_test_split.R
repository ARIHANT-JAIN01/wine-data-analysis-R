set.seed(123)
balanced_data <- subset(balanced_data, select = -type)
train_indices <- sample(1:nrow(balanced_data), size = 0.7 * nrow(balanced_data))
train_data <- balanced_data[train_indices, ]
test_data <- balanced_data[-train_indices, ]