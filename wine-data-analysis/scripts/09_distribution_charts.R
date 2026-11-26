
library(ggplot2)
library(gridExtra)
library(dplyr)

columns_to_plot <- c("fixed.acidity", "volatile.acidity", "citric.acid", "residual.sugar", 
                     "chlorides", "free.sulfur.dioxide", "total.sulfur.dioxide", 
                     "density", "pH", "sulphates", "alcohol")

precomputed_stats <- lapply(columns_to_plot, function(column_name) {
  list(
    mean_sd = wine.df %>%
      summarise(mean = mean(get(column_name), na.rm = TRUE), 
                sd = sd(get(column_name), na.rm = TRUE)),
    summary_by_quality = wine.df %>%
      group_by(quality) %>%
      summarise(mean_value = mean(get(column_name), na.rm = TRUE)) %>%
      arrange(quality)
  )
})

create_plots <- function(column_name, stats) {
  box_plot <- ggplot(wine.df, aes(x = factor(quality), y = .data[[column_name]])) +
    geom_boxplot(aes(fill = factor(quality))) +
    labs(title = paste("Boxplot of", column_name, "& quality"), x = "Quality", y = column_name) +
    theme_minimal() +
    theme(plot.title = element_text(color = "black", size = 11, face = "bold"))
  
  dist_plot <- ggplot(wine.df, aes(x = .data[[column_name]])) +
    geom_histogram(aes(y = ..density..), binwidth = 1, fill = "#943126", color = "black") +
    geom_density(alpha = .2, fill = "#DAA520") +
    stat_function(fun = dnorm, args = with(stats$mean_sd, list(mean = mean, sd = sd)), 
                  color = "#A04000", linetype = "dashed") +
    labs(title = paste("Distribution of", column_name), x = column_name, y = "Density") +
    theme_minimal()
  
  bar_plot <- ggplot(stats$summary_by_quality, aes(x = quality, y = mean_value, fill = mean_value)) +
    geom_text(aes(label = round(mean_value, 2)), vjust = -0.3, size = 3) +
    geom_col() +
    scale_fill_gradient(low = "white", high = "#DAA520") +
    theme_minimal() +
    labs(title = paste("Mean", column_name, "by Quality"), x = "Quality", y = paste("Mean", column_name))
  
  grid.arrange(box_plot, dist_plot, bar_plot + guides(fill = "none"),
               nrow = 2, ncol = 2)
}

plot_list <- mapply(create_plots, columns_to_plot, precomputed_stats, SIMPLIFY = FALSE, USE.NAMES = TRUE)
for (name in names(plot_list)) {
  print(plot_list[[name]])
}
