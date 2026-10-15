d <- iris
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)
top_group <- paste0(names(which.max(grp_means$Sepal.Length))," with mean Sepal.Length: ", max(grp_means$Sepal.Length))
grand_mean <- mean(d$Sepal.Length)

png('plot.png')
barplot(grp_means$Sepal.Length, main="Group Means of Sepal.Length", xlab = "Species", ylab = "Mean Sepal.Length")
dev.off()
