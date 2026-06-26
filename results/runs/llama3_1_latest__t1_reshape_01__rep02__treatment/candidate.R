# Group-wise summary of Sepal.Length by Species
d <- iris
# summarize Sepal.Length across levels of Species
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)
top_group <- with(grp_means, Species[which.max(Sepal.Length)])
grand_mean <- with(d, mean(Sepal.Length))
# add a visualization of the group means
png('plot.png')
barplot(grp_means$Sepal.Length, names.arg = grp_means$Species,
        main = 'Mean Sepal.Length by Species', xlab = 'Species',
        ylab = 'Mean Sepal.Length', col = 'lightblue')
legend('topright', legend = top_group, bty = 'n', 
       col = 'black', pch = 15, pt.cex = 1.2, text.col = 'black')
dev.off()
