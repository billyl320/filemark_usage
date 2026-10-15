<<<<<<< SEARCH
# summarize Sepal.Length across levels of Species
=======
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)
>>>>>>> REPLACE

<<<<<<< SEARCH
# summarize Sepal.Length across levels of Species
=======
top_group <- grp_means[which.max(grp_means$Sepal.Length), "Species"]
>>>>>>> REPLACE

<<<<<<< SEARCH
# summarize Sepal.Length across levels of Species
=======
grand_mean <- mean(d$Sepal.Length)
>>>>>>> REPLACE

<<<<<<< SEARCH
# add a visualization of the group means
=======
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species, main = "Mean Sepal Length by Species", ylab = "Mean Sepal Length")
dev.off()
>>>>>>> REPLACE
