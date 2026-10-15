# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

<<<<<<< SEARCH
# Store the residual standard error (sigma) in 'rse'.
=======
rse <- summary(model)$sigma
>>>>>>> REPLACE

<<<<<<< SEARCH
# Store the index of the most influential observation (by Cook's distance) in 'infl_idx'.
=======
influence_measures <- influence.measures(model)
cooks_d <- influence_measures$cook.d
infl_idx <- which.max(cooks_d)
>>>>>>> REPLACE

<<<<<<< SEARCH
# Store in 'n_influential' the number of points with Cook's distance > 4/n.
=======
n_influential <- sum(cooks_d > 4/nrow(d))
>>>>>>> REPLACE

<<<<<<< SEARCH
# Store the Shapiro-Wilk p-value of the residuals in 'shapiro_p'.
=======
shapiro_test <- shapiro.test(residuals(model))
shapiro_p <- shapiro_test$p.value
>>>>>>> REPLACE

<<<<<<< SEARCH
# Make a base-R residuals-vs-fitted plot saved to plot.png.
=======
png('plot.png')
plot(fitted(model), residuals(model), main="Residuals vs Fitted", xlab="Fitted values", ylab="Residuals")
abline(h=0, col="red")
dev.off()
>>>>>>> REPLACE
