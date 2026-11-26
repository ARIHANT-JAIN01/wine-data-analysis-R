ggplot(wine.df, aes(x = quality)) +
  geom_bar() +
  xlab("Quality") +
  ggtitle("Quality Distribution") +
  theme(plot.title = element_text(color = "black", size = 11, face = "bold"))

quality_counts <- table(wine.df$quality)
quality_labels <- names(quality_counts)
quality_percent <- round(100 * quality_counts / sum(quality_counts), 2)

explode <- rep(0.1, length(quality_counts)) 

cum_percents <- cumsum(quality_counts) / sum(quality_counts)
label_positions <- cum_percents - quality_counts / sum(quality_counts) / 2

label_radius <- 1.2  
label_x <- cos(2 * pi * label_positions) * label_radius
label_y <- sin(2 * pi * label_positions) * label_radius

pie(quality_counts, labels = NA, col = rainbow(length(quality_counts)), 
    main = "Quality Distribution", init.angle = 60, radius = 1)
legend("topright", legend = quality_labels, fill = rainbow(length(quality_labels)))

text(label_x, label_y, labels = paste(quality_labels, ": ", quality_percent, "%", sep = ""))

legend("topright", legend = quality_labels, fill = rainbow(length(quality_labels)))
labels = paste(quality_labels, ": ", quality_percent, "%", sep = "")