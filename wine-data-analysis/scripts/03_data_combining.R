white_wine$type <- "white"
red_wine$type <- "red"

# Combine the two dataframes
wine.df <- rbind(white_wine, red_wine)
head(wine.df)