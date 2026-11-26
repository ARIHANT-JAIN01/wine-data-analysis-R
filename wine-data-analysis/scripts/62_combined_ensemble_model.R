test_results$comb = (test_results$knn + test_results$rf + test_results$xgb) /
  3


resample_result = postResample(pred = test_results$comb,  obs = test_results$density)


print(resample_result)