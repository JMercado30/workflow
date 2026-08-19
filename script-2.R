library(tidyverse)

diamonds_plot <- ggplot(diamonds, aes(x = cut, y = price, fill = cut)) +
	geom_violin(trim = FALSE, alpha = 0.75, color = "white") +
	geom_boxplot(width = 0.12, fill = "white", color = "grey25", outlier.shape = NA) +
	scale_y_log10() +
	scale_fill_brewer(palette = "Set2") +
	labs(
		title = "The Price Shape of a Diamond",
		subtitle = "Price distributions across the five diamond cuts",
		x = "Cut quality",
		y = "Price (USD, logarithmic scale)",
		fill = "Cut quality"
	) +
	theme_minimal(base_size = 13) +
	theme(
		plot.title = element_text(face = "bold", size = 16),
		plot.subtitle = element_text(color = "grey40"),
		legend.position = "none",
		panel.grid.minor = element_blank()
	)

ggsave("diamonds-2.png", diamonds_plot, width = 10, height = 7, dpi = 300)
