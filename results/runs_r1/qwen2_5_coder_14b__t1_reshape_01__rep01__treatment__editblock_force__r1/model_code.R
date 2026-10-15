<<<<<<< SEARCH
d <- iris
# summarize Sepal.Length across levels of Species
=======
d <- iris

# Use aggregate() to compute the mean of Sepal.Length for each level of Species and store the resulting data frame in 'grp_means'.
grp_means <- aggregate(Sepal.Length ~ Species, d, mean)

# Store the level of Species with the highest mean Sepal.Length (as a character string) in 'top_group'.
top_group <- grp_means[which.max(grp_means$Sepal.Length), "Species"]

# Store the overall (grand) mean of Sepal.Length in 'grand_mean'.
grand_mean <- mean(d$Sepal.Length)
>>>>>>> REPLACE

<<<<<<< SEARCH
# add a visualization of the group means
=======
# Add a base-R barplot of the group means saved to plot.png.
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species, main = "Mean Sepal Length by Species", ylab = "Mean Sepal Length")
dev.off()
>>>>>>> REPLACE
