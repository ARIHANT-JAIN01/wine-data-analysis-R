# Create output folder for plots
dir.create("output/plots",
           recursive = TRUE,
           showWarnings = FALSE)

# Find all numbered R scripts
script_files <- list.files(
  "scripts",
  pattern = "^[0-9]+[A-Za-z]?_.*\\.R$",
  full.names = TRUE
)

# Skip the setup script
script_files <- script_files[
  basename(script_files) != "01_setup.R"
]

# Sort scripts into numerical order
script_files <- sort(script_files)

# Open PNG graphics device
png(
  filename = "output/plots/plot_%03d.png",
  width = 1600,
  height = 1200,
  res = 150
)

tryCatch({
  
  # Run scripts and capture their plots
  for (file in script_files) {
    cat("Running:", basename(file), "\n")
    
    source(
      file,
      local = .GlobalEnv,
      echo = FALSE,
      print.eval = TRUE
    )
  }
  
}, finally = {
  
  # Close graphics device
  dev.off()
  
})

cat("Plot saving process completed.\n")