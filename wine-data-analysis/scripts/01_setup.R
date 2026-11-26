
# ==========================================
# WINE QUALITY ANALYSIS PROJECT
# File: 01_setup.R
# Purpose: Project setup and package loading
# ==========================================

# 1. Check the R version
R.version.string

# 2. Create output folder if it does not exist
if (!dir.exists("output")) {
  dir.create("output")
}

# 3. Required packages
required_packages <- c(
  "tidyverse",
  "ggplot2",
  "gridExtra",
  "dplyr",
  "corrplot",
  "outliers",
  "MASS",
  "car",
  "e1071",
  "randomForest",
  "gbm",
  "caret",
  "lmtest",
  "olsrr"
)

# 4. Install packages that are not already installed
installed_packages <- rownames(installed.packages())

for (pkg in required_packages) {
  if (!pkg %in% installed_packages) {
    install.packages(pkg)
  }
}

# 5. Load packages
for (pkg in required_packages) {
  library(pkg, character.only = TRUE)
}

# 6. Display project information
cat("Wine Quality Analysis Project Setup Completed!\n")

# 7. Check dataset files
cat("\nFiles available in data folder:\n")
print(list.files("data"))



