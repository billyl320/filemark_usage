# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# add diagnostics below
rse <- model$sigma  # Store the residual standard error in 'rse'
infl_idx <- which.max(model$coefficients[["CookDist"]])  # Using Cook's distance, store the row index of the single most influential observation in 'infl_idx'
n_influential <- sum(model$coefficients[["CookDist"]] > 4/nrow(d))  # Count observations whose Cook's distance exceeds 4/n (n = number of observations) and store that count in 'n_influential'
shapiro_p <- shapiro.test(residuals(model))$p.value  # Run a Shapiro-Wilk normality test on the residuals and store its p-value in 'shapiro_p'

# Residuals-vs-fitted plot
png('plot.png')
plot(fitted(model), residuals(model))
abline(h = 0, col = "red")
dev.off()
