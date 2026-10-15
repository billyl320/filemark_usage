# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
>>>>>>> 
# Store the residual standard error (sigma) in 'rse'
rse <- summary(model)$sigma
<<<<<<< extract_sigma
summary(model)
=======
rse <- summary(model)$sigma
>>>>>>> REPLACE

# Store the index of the most influential observation (by Cook's distance) in 'infl_idx'
infl_idx <- which(summary(model)$coefficients[,"Std. Error"] == max(summary(model)$coefficients[,"Std. Error"]))
<<<<<<< extract_infl_idx
summary(model)
=======
infl_idx <- which(summary(model)$coefficients[,"Std. Error"] == max(summary(model)$coefficients[,"Std. Error"]))
>>>>>>> REPLACE

# Store in 'n_influential' the number of points with Cook's distance > 4/n
n_influential <- sum(cooks.distance(model) > 4/length(d$mpg))
<<<<<<< extract_n_influential
summary(model)
>>>>>>> 
# Store the Shapiro-Wilk p-value of the residuals in 'shapiro_p'
shapiro_p <- shapiro.test(residuals(model))$p.value
<<<<<<< extract_shapiro_p
summary(model)
>>>>>>> REPLACE

# Make a base-R residuals-vs-fitted plot saved to plot.png
png('plot.png')
plot(fitted(model), residuals(model))
dev.off()
