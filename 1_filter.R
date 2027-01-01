# Input file: titanic.csv
# Output file: third_class.csv

# Read the passenger data into a data frame.
df <- read.csv("titanic.csv")

# Keep only passengers in third class.
df <- df[df$Pclass == 3, ]

# Save the filtered data without row names.
write.csv(df, "third_class.csv", row.names = FALSE)
