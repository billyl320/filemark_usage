d <- iris
grp_means <- aggregate(Sepal.Length ~ Species, data = d, mean)
top_group <- aggregate(Sepal.Length ~ Species, data = d, function(x) { names(which.max(x)) })
grand_mean <- mean(d$Sepal.Length)

png('plot.png')
barplot(grp_means$Sepal.Length, main = 'Group Means of Sepal.Length', xlab = 'Species', ylab = 'Mean Sepal.Length',
        col = c('red', 'green', 'blue'), border = NA)
dev.off()
