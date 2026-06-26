# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))
# add diagnostics below

# Store the residual standard error in variable 'rse'
rse <- sigma(model)

# Using Cook's distance, store the row index of the single most influential observation in 'infl_idx'
cook_dist <- cooks.distance(model)
infl_idx <- which.max(cook_dist)

# Count observations whose Cook's distance exceeds 4/n and store that count in 'n_influential'
n <- nrow(d)
n_influential <- sum(cook_dist > 4/n)

# Run a Shapiro-Wilk normality test on the residuals and store its p-value in 'shapiro_p'
shapiro_p <- shapiro.test(residuals(model))$p.value

# Create a residuals-vs-fitted plot using base graphics and save it to plot.png
png('plot.png')
plot(fitted(model), residuals(model), main="Residuals vs Fitted", xlab="Fitted values", ylab="Residuals")
abline(h=0, col="red")
dev.off()
