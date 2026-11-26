features <- colnames(wine.df)[1:(ncol(wine.df) - 1)]
class_col <- "quality"
outlier_rows <- detect_outliers_class_specific(wine.df, features, class_col)

for (class in unique(wine.df[[class_col]])) {
  class_as_character <- as.character(class)
  total_in_class <- sum(wine.df[[class_col]] == class)
  if (is.null(outlier_rows[[class_as_character]])) {
    cat(paste("Quality", class_as_character, "has 0 outliers out of", total_in_class, "data, 0%.\n"))
  } else {
    num_outliers <- length(outlier_rows[[class_as_character]])
    percentage_outliers <- round((num_outliers / total_in_class) * 100, 2)
    cat(paste("Quality", class_as_character, "has", num_outliers, "outliers out of", total_in_class, "data,", percentage_outliers, "%.\n"))
  }
}