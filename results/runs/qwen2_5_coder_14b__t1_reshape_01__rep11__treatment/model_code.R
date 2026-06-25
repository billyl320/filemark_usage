# Group-wise summary of Sepal.Length by Species
d <- iris

# summarize Sepal.Length across levels of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)

# Store the level of Species with the highest mean Sepal.Length (as a character string) in 'top_group'
top_group <- grp_means[which.max(grp_means$Sepal.Length), "Species"]

# Store the overall (grand) mean of Sepal.Length in 'grand_mean'
grand_mean <- mean(d$Sepal.Length)

# add a visualization of the group means
png('plot.png')
barplot(height = grp_means$Sepal.Length, names.arg = grp_means$Species, 
        main = "Mean Sepal Length by Species", ylab = "Mean Sepal Length")
dev.off()
