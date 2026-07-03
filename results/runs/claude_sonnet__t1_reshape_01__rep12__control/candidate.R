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
bar_mids <- barplot(
  grp_means$Sepal.Length,
  names.arg = as.character(grp_means$Species),
  col = "steelblue",
  main = "Mean Sepal.Length by Species",
  xlab = "Species",
  ylab = "Mean Sepal.Length",
  ylim = c(0, max(grp_means$Sepal.Length) * 1.2)
)
abline(h = grand_mean, col = "red", lty = 2)
text(bar_mids, grp_means$Sepal.Length, labels = round(grp_means$Sepal.Length, 2), pos = 3)
legend("topright", legend = "Grand mean", col = "red", lty = 2, bty = "n")
dev.off()
