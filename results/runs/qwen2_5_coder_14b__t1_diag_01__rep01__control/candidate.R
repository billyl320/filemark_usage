# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# 1. Store the residual standard error (sigma) in 'rse'
rse <- summary(model)$sigma

# 2. Store the index of the most influential observation (by Cook's distance) in 'infl_idx'
cooks_dist <- cooks.distance(model)
infl_idx <- which(cooks_dist == max(cooks_dist), arr.ind = TRUE)

# 3. Store in 'n_influential' the number of points with Cook's distance > 4/n
n_influential <- sum(cooks_dist > 4 / nrow(d))

# 4. Store the Shapiro-Wilk p-value of the residuals in 'shapiro_p'
shapiro_test <- shapiro.test(residuals(model))
shapiro_p <- shapiro_test$p.value

# 5. Make a base-R residuals-vs-fitted plot saved to plot.png
png('plot.png')
plot(fitted(model), residuals(model), main = "Residuals vs Fitted", xlab = "Fitted values", ylab = "Residuals")
abline(h = 0, col = "red")
dev.off()
