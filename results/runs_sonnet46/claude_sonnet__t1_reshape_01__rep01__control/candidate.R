d <- iris

grp_means <- aggregate(Sepal.Length ~ Species, data = d, FUN = mean)

top_group <- as.character(grp_means$Species[which.max(grp_means$Sepal.Length)])

grand_mean <- mean(d$Sepal.Length)

png('plot.png')
barplot(grp_means$Sepal.Length,
        names.arg = as.character(grp_means$Species),
        xlab = "Species",
        ylab = "Mean Sepal.Length",
        main = "Group Means of Sepal.Length by Species")
abline(h = grand_mean, lty = 2, col = "red")
dev.off()
