d <- iris
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)
top_group <- with(grp_means, Species[which.max(Sepal.Length)])
grand_mean <- with(d, mean(Sepal.Length))
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species,
        main = 'Group Means of Sepal.Length', xlab = 'Species',
        ylab = 'Mean Sepal.Length', col = 'lightblue')
dev.off()
