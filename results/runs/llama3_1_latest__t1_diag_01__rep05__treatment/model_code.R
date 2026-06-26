# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# add diagnostics below
rse <- model$sigma  # Store the residual standard error (sigma) in a variable named 'rse'
infl_idx <- which.max(cooks.distance(model))  # Using Cook's distance, store the row index of the single most influential observation in 'infl_idx'
n_influential <- sum(cooks.distance(model) > 4/nrow(d))  # Count observations whose Cook's distance exceeds 4/n (n = number of observations) and store that count in 'n_influential'
shapiro_p <- shapiro.test(residuals(model))$p.value  # Run a Shapiro-Wilk normality test on the residuals and store its p-value in 'shapiro_p'

# Create a residuals-vs-fitted plot using base graphics
png('plot.png')
plot(fitted(model), residuals(model))
abline(0, 1)
dev.off()
