# Group-wise summary of Sepal.Length by Species
d <- iris
# summarize Sepal.Length across levels of Species
# add a visualization of the group means

# 1. Per-group means of Sepal.Length by Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

# 2. Species level with the largest mean Sepal.Length (character)
top_group <- as.character(grp_means$Species[which.max(grp_means$Sepal.Length)])

# 3. Grand mean of Sepal.Length
grand_mean <- mean(d$Sepal.Length)

# Report
print(grp_means)
cat("Top group:", top_group, "\n")
cat("Grand mean:", grand_mean, "\n")

# 4. Base-R barplot of the group means saved to plot.png
png('plot.png')
bar_heights <- grp_means$Sepal.Length
names(bar_heights) <- as.character(grp_means$Species)
barplot(bar_heights,
        main = "Mean Sepal.Length by Species",
        xlab = "Species",
        ylab = "Mean Sepal.Length",
        col = "steelblue")
abline(h = grand_mean, col = "red", lty = 2, lwd = 2)
dev.off()
