# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# add diagnostics below

# Store the residual standard error (the model's sigma) in a variable named 'rse'
rse <- summary(model)$sigma

# Using Cook's distance, store the row index of the single most influential observation in 'infl_idx'
cooksd <- cooks.distance(model)
infl_idx <- which(cooksd == max(cooksd), arr.ind = TRUE)

# Count observations whose Cook's distance exceeds 4/n (n = number of observations) and store that count in 'n_influential'
n_influential <- sum(cooksd > 4/nrow(d))

# Run a Shapiro-Wilk normality test on the residuals and store its p-value in 'shapiro_p'
shapiro_test <- shapiro.test(residuals(model))
shapiro_p <- shapiro_test$p.value

# Create a residuals-vs-fitted plot using base graphics and save it to plot.png
png('plot.png')
plot(fitted(model), residuals(model), main="Residuals vs Fitted", xlab="Fitted values", ylab="Residuals")
abline(h=0, col="red")
dev.off()
