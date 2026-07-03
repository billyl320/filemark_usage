# Group-wise summary of Sepal.Length by Species
d <- iris
# summarize Sepal.Length across levels of Species
# Use aggregate() to compute the mean of Sepal.Length for each level of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

# Store the level of Species with the highest mean Sepal.Length as a character string
top_group <- as.character(grp_means$Species[which.max(grp_means$Sepal.Length)])

# Store the overall (grand) mean of Sepal.Length
grand_mean <- mean(d$Sepal.Length)

# add a visualization of the group means
# Add a base-R barplot of the group means saved to plot.png
png('plot.png')
barplot(grp_means$Sepal.Length,
        names.arg = grp_means$Species,
        xlab = 'Species',
        ylab = 'Mean Sepal.Length',
        main = 'Mean Sepal.Length by Species',
        col = 'steelblue')
abline(h = grand_mean, col = 'red', lwd = 2, lty = 2)
dev.off()
