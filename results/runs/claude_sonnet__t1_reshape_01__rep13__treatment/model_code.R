# Group-wise summary of Sepal.Length by Species
d <- iris

# Compute the mean Sepal.Length for each level of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

# Identify the Species level with the highest mean Sepal.Length
top_group <- as.character(grp_means$Species[which.max(grp_means$Sepal.Length)])

# Compute the overall (grand) mean of Sepal.Length
grand_mean <- mean(d$Sepal.Length)

# Visualize the group means with a base-R barplot
png('plot.png')
barplot(
  height = grp_means$Sepal.Length,
  names.arg = grp_means$Species,
  xlab = "Species",
  ylab = "Mean Sepal.Length",
  main = "Mean Sepal.Length by Species",
  col = "steelblue"
)
abline(h = grand_mean, lty = 2, col = "red")
dev.off()
