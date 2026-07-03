# Group-wise summary of Sepal.Length by Species
d <- iris
# summarize Sepal.Length across levels of Species
# Compute the mean of Sepal.Length for each level of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

# Level of Species with the highest mean Sepal.Length (as character string)
top_group <- as.character(grp_means$Species[which.max(grp_means$Sepal.Length)])

# Overall (grand) mean of Sepal.Length
grand_mean <- mean(d$Sepal.Length)

# add a visualization of the group means
# Base-R barplot of the group means saved to plot.png
png('plot.png')
barplot(grp_means$Sepal.Length,
        names.arg = grp_means$Species,
        main = "Mean Sepal.Length by Species",
        xlab = "Species",
        ylab = "Mean Sepal.Length",
        col = "steelblue")
abline(h = grand_mean, col = "red", lty = 2, lwd = 2)
dev.off()
