wine.df$type <- ifelse(wine.df$type == "red", 1, 0)
in_train <-
  createDataPartition(wine.df$alcohol, p = 0.75, list = FALSE)
training <- wine.df[in_train, ]
testing <- wine.df[-in_train, ]
nrow(training)
nrow(testing)