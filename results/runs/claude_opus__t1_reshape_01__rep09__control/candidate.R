# Group-wise summary of Sepal.Length by Species
d <- iris
# summarize Sepal.Length across levels of Species
# add a visualization of the group means

# 1. Per-group means of Sepal.Length by Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

# 2. Species level with the largest mean Sepal.Length
top_group <- as.character(grp_means$Species[which.max(grp_means$Sepal.Length)])

# 3. Grand mean of Sepal.Length
grand_mean <- mean(d$Sepal.Length)

# Print summaries
print(grp_means)
cat("Top group:", top_group, "\n")
cat("Grand mean:", grand_mean, "\n")

# 4. Base-R barplot of the group means saved to plot.png
png('plot.png')
bp <- barplot(grp_means$Sepal.Length,
              names.arg = grp_means$Species,
              col = "steelblue",
              xlab = "Species",
              ylab = "Mean Sepal.Length",
              main = "Mean Sepal.Length by Species",
              ylim = c(0, max(grp_means$Sepal.Length) * 1.15))
abline(h = grand_mean, col = "red", lwd = 2, lty = 2)
text(bp, grp_means$Sepal.Length,
     labels = round(grp_means$Sepal.Length, 2),
     pos = 3)
legend("topleft",
       legend = paste("Grand mean =", round(grand_mean, 2)),
       col = "red", lwd = 2, lty = 2, bty = "n")
dev.off()
