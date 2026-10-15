# Group-wise summary of Sepal.Length by Species
d <- iris
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)
top_group <- grp_means[which.max(grp_means$Sepal.Length), "Species"]
grand_mean <- mean(d$Sepal.Length)
png('plot.png')
barplot(height = grp_means$Sepal.Length, names.arg = grp_means$Species, main = "Mean Sepal Length by Species", ylab = "Mean Sepal Length")
dev.off()
