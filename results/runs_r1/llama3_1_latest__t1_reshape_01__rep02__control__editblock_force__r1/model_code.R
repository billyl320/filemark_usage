# Group-wise summary of Sepal.Length by Species
d <- iris
# summarize Sepal.Length across levels of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)
# add a visualization of the group means
top_group <- with(grp_means, Species[which.max(Sepal.Length)])
grand_mean <- with(d, mean(Sepal.Length))
# Make a base-R barplot of the group means saved to plot.png.
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species,
        main = 'Group Means of Sepal.Length by Species',
        ylab = 'Mean Sepal.Length', xlab = 'Species')
dev.off()
