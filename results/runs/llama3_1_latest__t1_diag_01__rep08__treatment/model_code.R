# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# Store the residual standard error (the model's sigma) in a variable named 'rse'
rse <- summary(model)$sigma

# Using Cook's distance, store the row index of the single most influential observation in 'infl_idx'
cooks_d <- influence(model)$cooksd
infl_idx <- which.max(cooks_d)

# Count observations whose Cook's distance exceeds 4/n (n = number of observations) and store that count in 'n_influential'
n_obs <- nrow(d)
n_influential <- sum(cooks_d > 4 / n_obs)

# Run a Shapiro-Wilk normality test on the residuals and store its p-value in 'shapiro_p'
residuals <- resid(model)
shapiro_wilks_test <- shapiro.test(residuals)
shapiro_p <- shapiro_wilks_test$p.value

# Create a residuals-vs-fitted plot using base graphics and save it to plot.png
png('plot.png')
plot(fitted(model), residuals, main = 'Residuals vs Fitted Values', xlab = 'Fitted Values', ylab = 'Residuals')
abline(h = 0)
dev.off()
