# Group-wise summary of Sepal.Length by Species
d <- iris

# summarize Sepal.Length across levels of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

# Store the Species level with the largest mean Sepal.Length in 'top_group' (character)
top_group <- as.character(grp_means$Species[which.max(grp_means$Sepal.Length)])

# Store the grand mean of Sepal.Length in 'grand_mean'
grand_mean <- mean(d$Sepal.Length)

# add a visualization of the group means
png('plot.png')
barplot(grp_means$Sepal.Length, 
        names.arg = grp_means$Species, 
        main = "Mean Sepal.Length by Species", 
        ylab = "Mean Sepal.Length")
dev.off()
