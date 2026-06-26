# Group-wise summary of Sepal.Length by Species
d <- iris
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)
top_group <- names(which.max(grp_means$Sepal.Length))
grand_mean <- mean(d$Sepal.Length)

png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species, main = 'Group Means of Sepal.Length', xlab = 'Species', ylab = 'Mean Sepal.Length')
dev.off()
