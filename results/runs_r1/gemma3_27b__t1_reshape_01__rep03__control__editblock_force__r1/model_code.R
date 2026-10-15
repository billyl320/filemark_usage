# Group-wise summary of Sepal.Length by Species
d <- iris
# summarize Sepal.Length across levels of Species
# add a visualization of the group means

<<<<<<< SEARCH
# summarize Sepal.Length across levels of Species
# add a visualization of the group means
>>>>>>> REPLACE
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)
top_group <- names(grp_means[which.max(grp_means$Sepal.Length), ])
grand_mean <- mean(d$Sepal.Length)

png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species,
        xlab = "Species", ylab = "Mean Sepal Length",
        main = "Mean Sepal Length by Species")
dev.off()
