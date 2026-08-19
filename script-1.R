result <- sum(1:10)
print(result)

library(tidyverse)

diamonds_plot <- ggplot(diamonds, aes(x = carat, y = price, color = clarity)) +
	geom_point(alpha = 0.35, size = 1.2) +
	facet_wrap(~cut) +
	scale_color_brewer(palette = "Set2") +
	labs(
		title = "Diamond Prices Rise with Carat Weight",
		subtitle = "Price and clarity across the five diamond cuts",
		x = "Carat weight",
		y = "Price (USD)",
		color = "Clarity"
	) +
	theme_minimal(base_size = 13) +
	theme(
		plot.title = element_text(face = "bold", size = 16),
		plot.subtitle = element_text(color = "grey40"),
		legend.position = "bottom",
		panel.grid.minor = element_blank()
	)

ggsave("diamonds-1.png", diamonds_plot, width = 10, height = 7, dpi = 300)