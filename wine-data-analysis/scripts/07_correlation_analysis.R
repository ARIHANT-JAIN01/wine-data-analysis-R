library(corrplot)

correlation_matrix <- cor(wine.df[, -which(names(wine.df) == "type")])

corrplot(correlation_matrix, method = "color", tl.cex = 0.7, tl.col = "black", addrect = 2)
