pr.multiple = predict(linFit, newdata=testing)
cor(testing$quality, pr.multiple)^2

print(dim(testing))