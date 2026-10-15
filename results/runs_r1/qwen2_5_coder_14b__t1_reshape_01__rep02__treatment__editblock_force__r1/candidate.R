# Group-wise summary of Sepal.Length by Species
d <- iris
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species, main = "Mean Sepal Length by Species", ylab = "Mean Sepal Length")
dev.off()
