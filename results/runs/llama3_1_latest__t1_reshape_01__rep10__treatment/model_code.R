# Group-wise summary of Sepal.Length by Species
d <- iris

# summarize Sepal.Length across levels of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)
top_group <- with(grp_means, Species[which.max(Sepal.Length)])
grand_mean <- with(d, mean(Sepal.Length))

# add a visualization of the group means
png('plot.png')
barplot(with(grp_means, Sepal.Length), 
        names.arg = with(grp_means, levels(Species)), 
        main = 'Group Means of Sepal.Length', 
        xlab = 'Species', ylab = 'Mean Sepal.Length',
        col = 'blue')
dev.off()
