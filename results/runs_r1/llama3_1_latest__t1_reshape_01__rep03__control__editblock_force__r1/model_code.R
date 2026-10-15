# Group-wise summary of Sepal.Length by Species
d <- iris
# compute per-group means of Sepal.Length by Species with aggregate()
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)
# store the Species level with the largest mean Sepal.Length in 'top_group'
top_group <- names(which.max(grp_means$Sepal.Length))[1]
# store the grand mean of Sepal.Length in 'grand_mean'
grand_mean <- mean(d$Sepal.Length)

png('plot.png')
barplot(grp_means$Sepal.Length, 
        names.arg = grp_means$Species,
        main = "Group Means of Sepal.Length by Species",
        xlab = "Species", ylab = "Mean Sepal.Length")
dev.off()
