<<<<<<< SEARCH
# Group-wise summary of Sepal.Length by Species
d <- iris
# summarize Sepal.Length across levels of Species
# add a visualization of the group means
=======
# Group-wise summary of Sepal.Length by Species
d <- iris
# summarize Sepal.Length across levels of Species
# add a visualization of the group means

# 1. Compute per-group means of Sepal.Length by Species with aggregate(), stored in data frame 'grp_means'
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

# 2. Store the Species level with the largest mean Sepal.Length in 'top_group' (character)
top_group <- grp_means$Species[which.max(grp_means$Sepal.Length)]

# 3. Store the grand mean of Sepal.Length in 'grand_mean'
grand_mean <- mean(d$Sepal.Length)

# 4. Make a base-R barplot of the group means saved to plot.png
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species, main = "Mean Sepal.Length by Species", ylab = "Mean Sepal.Length")
dev.off()
>>>>>>> REPLACE
