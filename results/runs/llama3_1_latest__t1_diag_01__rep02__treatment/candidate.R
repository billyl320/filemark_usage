# Regression diagnostics for mtcars
d <- mtcars
model <- lm(mpg ~ wt + hp, data = d)
print(summary(model))

# add diagnostics below
rse <- summary(model)$sigma  # residual standard error (the model's sigma)
infl_idx <- which.max(cooks.distance(model))  # row index of the single most influential observation
n_influential <- sum(cooks.distance(model) > 4/nrow(d))  # count observations whose Cook's distance exceeds 4/n
shapiro_p <- shapiro.test(residuals(model))$p.value  # Shapiro-Wilk normality test on the residuals

png('plot.png')
plot(fitted(model), residuals(model))
abline(h = 0, col = 'red')
dev.off()
