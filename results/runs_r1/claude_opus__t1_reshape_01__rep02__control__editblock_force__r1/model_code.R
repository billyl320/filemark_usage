<<<<<<< SEARCH
# summarize Sepal.Length across levels of Species
# add a visualization of the group means
=======
# summarize Sepal.Length across levels of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

# Species level with the largest mean Sepal.Length
top_group <- as.character(grp_means$Species[which.max(grp_means$Sepal.Length)])

# grand mean of Sepal.Length
grand_mean <- mean(d$Sepal.Length)

# add a visualization of the group means
png('plot.png')
barplot(grp_means$Sepal.Length,
        names.arg = grp_means$Species,
        xlab = 'Species',
        ylab = 'Mean Sepal.Length',
        main = 'Mean Sepal.Length by Species')
abline(h = grand_mean, lty = 2)
dev.off()
>>>>>>> REPLACE
