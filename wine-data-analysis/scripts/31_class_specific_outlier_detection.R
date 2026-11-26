detect_outliers_class_specific <- function(df, features, class_col) {
  outlier_indices <- list()
  
  unique_classes <- unique(df[[class_col]])
  for (class in unique_classes) {
    class_df <- df[df[[class_col]] == class, ]
    class_outliers <- numeric()
    
    if (nrow(class_df) > 0) {
      for (c in features) {
        Q1 <- quantile(class_df[[c]], 0.25, na.rm = TRUE)
        Q3 <- quantile(class_df[[c]], 0.75, na.rm = TRUE)
        IQR <- Q3 - Q1
        outlier_step <- IQR * 1.5
        
        # Detect outliers within class
        outliers <- which(class_df[[c]] < Q1 - outlier_step | class_df[[c]] > Q3 + outlier_step)
        class_outliers <- c(class_outliers, outliers)
      }
    }
    
    outlier_indices[[as.character(class)]] <- unique(class_outliers) + min(which(df[[class_col]] == class)) - 1
  }
  
  return(outlier_indices)
}

features <- colnames(wine.df)[1:(ncol(wine.df) - 1)]
class_col <- "quality"
outlier_rows <- detect_outliers_class_specific(wine.df, features, class_col)

for (class in names(outlier_rows)) {
  num_outliers <- length(outlier_rows[[class]])
  cat(paste("Quality", class, "has", num_outliers, "outliers.\n"))
}
