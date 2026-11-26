ctrl <- trainControl(method = "repeatedcv", 
                     number = 10, repeats = 1)

test_results <- data.frame(density = testing$density)