
# ==========================================
# WINE QUALITY ANALYSIS PROJECT
# File: 02_data_loading.R
# Purpose: Load and combine wine datasets
# ==========================================

# 1. Load the red wine dataset
red_wine <- read.csv(
  "data/winequality-red.csv",
  header = TRUE,
  sep = ";",
  dec = "."
)

# 2. Load the white wine dataset
white_wine <- read.csv(
  "data/winequality-white.csv",
  header = TRUE,
  sep = ";",
  dec = "."
)

# 3. Add wine type column
red_wine$type <- "Red"
white_wine$type <- "White"

# 4. Combine both datasets
wine.df <- rbind(red_wine, white_wine)

# 5. Display dataset information
cat("Red wine dataset dimensions:\n")
print(dim(red_wine))

cat("\nWhite wine dataset dimensions:\n")
print(dim(white_wine))

cat("\nCombined dataset dimensions:\n")
print(dim(wine.df))

# 6. Display first six rows
cat("\nFirst six rows of combined dataset:\n")
print(head(wine.df))

# 7. Display dataset structure
cat("\nDataset structure:\n")
str(wine.df)

# 8. Save combined dataset
write.csv(
  wine.df,
  "output/combined_wine_dataset.csv",
  row.names = FALSE
)

cat("\nWine datasets loaded and combined successfully!\n")
