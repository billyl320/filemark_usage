# Group-wise summary of Sepal.Length by Species
d <- iris
# summarize Sepal.Length across levels of Species
# add a visualization of the group means

# Compute per-group means of Sepal.Length by Species with aggregate()
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

# Store the Species level with the largest mean Sepal.Length in 'top_group'
top_group <- grp_means$Species[which.max(grp_means$Sepal.Length)]

# Store the grand mean of Sepal.Length
grand_mean <- mean(d$Sepal.Length)

# Make a base-R barplot of the group means
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species,
        xlab = "Species", ylab = "Mean Sepal Length",
        main = "Mean Sepal Length by Species")
abline(h = grand_mean, col = "red", lty = 2)
text(x = 1:length(grp_means$Species), y = grp_means$Sepal.Length + 0.2,
     labels = round(grp_means$Sepal.Length, 2))
dev.off()
