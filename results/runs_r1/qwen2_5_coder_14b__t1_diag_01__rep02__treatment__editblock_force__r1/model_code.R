<<<<<<< SEARCH
# add diagnostics below
=======
rse <- summary(model)$sigma

cook_d <- cooks.distance(model)
infl_idx <- which.max(cook_d)

n_influential <- sum(cook_d > 4/nrow(d))

shapiro_test <- shapiro.test(residuals(model))
shapiro_p <- shapiro_test$p.value

png('plot.png')
plot(fitted(model), residuals(model), main="Residuals vs Fitted", xlab="Fitted values", ylab="Residuals")
abline(h=0, col="red")
dev.off()
>>>>>>> REPLACE
