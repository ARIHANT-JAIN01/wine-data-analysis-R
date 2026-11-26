set.seed(123) 

target_size_minority <- 500
target_size_majority <- 1000  

oversample_class <- function(df, class, target_size) {
  class_data <- df[df$quality == class, ]
  oversampled_class_data <- class_data[sample(1:nrow(class_data), target_size, replace = TRUE), ]
  return(oversampled_class_data)
}

# Oversample minority classes
minority_classes <- c(3, 4, 8, 9)
oversampled_classes <- lapply(minority_classes, function(class) oversample_class(wine.df, class, target_size_minority))

# Undersample majority classes
majority_classes <- c(5, 6, 7)
undersampled_classes <- lapply(majority_classes, function(class) oversample_class(wine.df, class, target_size_majority))

# Combine the balanced classes with the rest of the data
balanced_data <- rbind(
  do.call(rbind, oversampled_classes), 
  do.call(rbind, undersampled_classes),
  wine.df[!wine.df$quality %in% c(minority_classes, majority_classes), ]
)

# Check the new distribution
table(balanced_data$quality)