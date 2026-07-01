# Group-wise summary of Sepal.Length by Species
d <- iris

# Compute the mean Sepal.Length for each level of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

# Determine the level of Species with the highest mean Sepal.Length
top_group <- as.character(grp_means$Species[which.max(grp_means$Sepal.Length)])

# Compute the overall (grand) mean of Sepal.Length
grand_mean <- mean(d$Sepal.Length)

# Visualization of the group means
png("plot.png")
barplot(
  grp_means$Sepal.Length,
  names.arg = grp_means$Species,
  xlab = "Species",
  ylab = "Mean Sepal.Length",
  main = "Mean Sepal.Length by Species",
  col = "steelblue"
)
abline(h = grand_mean, col = "red", lty = 2)
dev.off()
