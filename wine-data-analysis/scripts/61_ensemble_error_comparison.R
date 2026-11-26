apply(test_results, 2, function(x)
  mean(abs(x - test_results$density)))