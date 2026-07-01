# Group-wise summary of Sepal.Length by Species
d <- iris

# summarize Sepal.Length across levels of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

# Species level with the largest mean Sepal.Length
top_group <- as.character(grp_means$Species[which.max(grp_means$Sepal.Length)])

# grand mean of Sepal.Length
grand_mean <- mean(d$Sepal.Length)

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
abline(h = grand_mean, lty = 2, col = "red")
text(bp, grp_means$Sepal.Length, labels = round(grp_means$Sepal.Length, 2), pos = 3)
legend("topleft", legend = "Grand mean", lty = 2, col = "red", bty = "n")
dev.off()
