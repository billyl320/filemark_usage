# Group-wise summary of Sepal.Length by Species
d <- iris

# Compute per-group means of Sepal.Length by Species with aggregate()
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)

# Store the Species level with the largest mean Sepal.Length in 'top_group'
top_group <- names(grp_means[which.max(grp_means$Sepal.Length), "Species"])

# Store the grand mean of Sepal.Length in 'grand_mean'
grand_mean <- mean(d$Sepal.Length)

# Make a base-R barplot of the group means
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species,
        main = "Group Means of Sepal.Length by Species",
        xlab = "Species", ylab = "Mean Sepal.Length")
dev.off()
