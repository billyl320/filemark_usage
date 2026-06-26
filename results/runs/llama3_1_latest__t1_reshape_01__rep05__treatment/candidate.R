# Group-wise summary of Sepal.Length by Species
d <- iris

# summarize Sepal.Length across levels of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)
top_group <- with(grp_means, Species[Sepal.Length == max(Sepal.Length)])
grand_mean <- with(d, mean(Sepal.Length))

# add a visualization of the group means
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species,
        main = 'Group Means of Sepal.Length by Species',
        xlab = 'Species', ylab = 'Mean Sepal.Length',
        col = 'lightblue', border = NA)
dev.off()
