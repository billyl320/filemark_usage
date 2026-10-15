<<<<<<< SEARCH
# summarize Sepal.Length across levels of Species
=======
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)
top_group <- as.character(grp_means$Species[which.max(grp_means$Sepal.Length)])
grand_mean <- mean(d$Sepal.Length)
>>>>>>> REPLACE
<<<<<<< SEARCH
# add a visualization of the group means
=======
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species, main = "Mean Sepal.Length by Species")
dev.off()
>>>>>>> REPLACE
