# Group-wise summary of Sepal.Length by Species
d <- iris

# summarize Sepal.Length across levels of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

top_group <- as.character(grp_means$Species[which.max(grp_means$Sepal.Length)])

grand_mean <- mean(d$Sepal.Length)

# add a visualization of the group means
png('plot.png')
bp <- barplot(grp_means$Sepal.Length,
              names.arg = grp_means$Species,
              xlab = "Species",
              ylab = "Mean Sepal.Length",
              main = "Mean Sepal.Length by Species",
              col = "steelblue",
              ylim = c(0, max(grp_means$Sepal.Length) * 1.2))
abline(h = grand_mean, lty = 2, col = "red")
text(bp, grp_means$Sepal.Length, labels = round(grp_means$Sepal.Length, 2), pos = 3)
dev.off()
