# Group-wise summary of Sepal.Length by Species
d <- iris

# summarize Sepal.Length across levels of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

# store the level of Species with the highest mean Sepal.Length
top_group <- as.character(grp_means$Species[which.max(grp_means$Sepal.Length)])

# store the overall (grand) mean of Sepal.Length
grand_mean <- mean(d$Sepal.Length)

print(grp_means)
cat("Top group:", top_group, "\n")
cat("Grand mean:", grand_mean, "\n")

# add a visualization of the group means
png('plot.png')
bp <- barplot(
  grp_means$Sepal.Length,
  names.arg = grp_means$Species,
  col = "steelblue",
  ylim = c(0, max(grp_means$Sepal.Length) * 1.2),
  xlab = "Species",
  ylab = "Mean Sepal.Length",
  main = "Mean Sepal.Length by Species"
)
abline(h = grand_mean, col = "red", lty = 2)
text(bp, grp_means$Sepal.Length, labels = round(grp_means$Sepal.Length, 2), pos = 3)
dev.off()
