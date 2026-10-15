# Group-wise summary of Sepal.Length by Species
d <- iris

# Compute per-group means of Sepal.Length by Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)
top_group <- with(grp_means, Species[which.max(Sepal.Length)])
grand_mean <- mean(d$Sepal.Length)

# Make a base-R barplot of the group means
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species,
        main = 'Group Means of Sepal.Length by Species',
        xlab = 'Species', ylab = 'Mean Sepal.Length')
dev.off()
