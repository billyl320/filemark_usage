# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
residuals_model <- residuals(model)
rse <- summary(model)$sigma  # residual standard error (the model's sigma)

# Using Cook's distance to identify influential observations
cook_dist <- (1 - hatvalues(model))^2 / ((nrow(d) - 1) * summary(model)$sigma^2)
infl_idx <- which.max(cook_dist)  # row index of the single most influential observation

# Counting observations whose Cook's distance exceeds 4/n (n = number of observations)
n_influential <- sum(cook_dist > 4 / nrow(d))

# Shapiro-Wilk normality test on the residuals
shapiro_wilk_test <- shapiro.test(residuals_model)
shapiro_p <- shapiro_wilk_test$p.value

# Residuals-vs-fitted plot using base graphics and save it to plot.png
png('plot.png')
plot(fitted(model), residuals_model, main = 'Residuals vs Fitted', xlab = 'Fitted Values', ylab = 'Residuals')
abline(h = 0)
dev.off()
