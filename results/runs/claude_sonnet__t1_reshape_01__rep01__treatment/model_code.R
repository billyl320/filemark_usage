# Group-wise summary of Sepal.Length by Species
d <- iris

# Compute the mean Sepal.Length for each level of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

# Level of Species with the highest mean Sepal.Length
top_group <- as.character(grp_means$Species[which.max(grp_means$Sepal.Length)])

# Overall (grand) mean of Sepal.Length
grand_mean <- mean(d$Sepal.Length)

# Visualization of the group means
png('plot.png')
barplot(grp_means$Sepal.Length,
        names.arg = grp_means$Species,
        main = "Mean Sepal.Length by Species",
        xlab = "Species",
        ylab = "Mean Sepal.Length",
        col = "steelblue")
dev.off()
