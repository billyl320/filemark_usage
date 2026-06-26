# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# Store the residual standard error (the model's sigma) in a variable named 'rse'
rse <- summary(model)$sigma

# Using Cook's distance, store the row index of the single most influential observation in 'infl_idx'
cook_dist <- influence(model)$dfi
infl_idx <- which(cook_dist == max(cook_dist))[1]

# Count observations whose Cook's distance exceeds 4/n (n = number of observations) and store that count in 'n_influential'
n_obs <- nrow(d)
n_influential <- sum(cook_dist > 4 / n_obs)

# Run a Shapiro-Wilk normality test on the residuals and store its p-value in 'shapiro_p'
residuals <- residuals(model)
shapiro_test <- shapiro.test(residuals$Std.Resid)
shapiro_p <- shapiro_test$p.value

# Create a residuals-vs-fitted plot using base graphics
png('plot.png')
plot(fitted(model), residuals$Std.Resid, main = 'Residuals vs Fitted', xlab = 'Fitted Values', ylab = 'Residuals')
abline(h = 0)
dev.off()
