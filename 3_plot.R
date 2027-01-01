# Input file: survival.csv
# Output file: survival.png

# Load ggplot2 for creating the bar chart.
library(ggplot2)

# Read the survival summary into a data frame.
df <- read.csv("survival.csv")

# Create a bar chart of survival rate by sex.
survival_plot <- ggplot(df, aes(x = Sex, y = survival_rate)) +
  geom_col() +
  ylim(0, 1) +
  labs(
    title = "Survival by sex in third class",
    x = "Sex",
    y = "Survival rate"
  )

# Save the plot as an image.
ggsave("survival.png", plot = survival_plot)
