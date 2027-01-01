# Input file: third_class.csv
# Output file: survival.csv

# Load dplyr for grouping and summarising the data.
library(dplyr)

# Read the third-class passenger data into a data frame.
df <- read.csv("third_class.csv")

# Calculate the mean survival value for each sex.
survival_summary <- df |>
  group_by(Sex) |>
  summarise(survival_rate = mean(Survived))

# Save the summary without row names.
write.csv(survival_summary, "survival.csv", row.names = FALSE)
