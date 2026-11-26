library(outliers)

boxplot(subset(wine.df, select = -c(13)))$out
boxplot(subset(wine.df, select = -c(6,7,13)))$out