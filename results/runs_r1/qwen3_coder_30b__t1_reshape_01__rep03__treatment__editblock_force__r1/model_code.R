<<<<<<< SEARCH
# Group-wise summary of Sepal.Length by Species
d <- iris
# summarize Sepal.Length across levels of Species
# add a visualization of the group means
=======
# Group-wise summary of Sepal.Length by Species
d <- iris
# summarize Sepal.Length across levels of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)
top_group <- as.character(grp_means[which.max(grp_means$Sepal.Length), "Species"])
grand_mean <- mean(d$Sepal.Length)
# add a visualization of the group means
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species, main = "Mean Sepal.Length by Species", ylab = "Mean Sepal.Length")
dev.off()
>>>>>>> REPLACE
