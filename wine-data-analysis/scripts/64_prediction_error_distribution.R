y = exp(test_results$density)
error = y - yhat
hist(error, col = "hotpink")