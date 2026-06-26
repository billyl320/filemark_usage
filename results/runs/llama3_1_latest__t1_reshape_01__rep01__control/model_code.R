# Load iris dataset, store it in data frame 'd'
d <- iris

# Compute per-group means of Sepal.Length by Species with aggregate()
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)

# Identify the Species level with the largest mean Sepal.Length
top_group <- grp_means[which.max(grp_means$Sepal.Length), "Species"]

# Calculate the grand mean of Sepal.Length
grand_mean <- mean(d$Sepal.Length)

# Create a barplot of the group means and save it to 'plot.png'
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species,
        main = "Group Means of Sepal.Length by Species",
        xlab = "Species", ylab = "Mean Sepal.Length")
dev.off()
