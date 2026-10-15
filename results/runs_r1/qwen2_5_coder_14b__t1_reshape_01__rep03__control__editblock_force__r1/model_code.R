<<<<<<< SEARCH
# summarize Sepal.Length across levels of Species
# add a visualization of the group means
=======
# Compute per-group means of Sepal.Length by Species with aggregate()
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)

# Store the Species level with the largest mean Sepal.Length in 'top_group'
top_group <- grp_means[which.max(grp_means$Sepal.Length), "Species"]

# Store the grand mean of Sepal.Length in 'grand_mean'
grand_mean <- mean(d$Sepal.Length)

# Make a base-R barplot of the group means saved to plot.png
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species, main = "Mean Sepal Length by Species", ylab = "Mean Sepal Length")
dev.off()
>>>>>>> REPLACE
