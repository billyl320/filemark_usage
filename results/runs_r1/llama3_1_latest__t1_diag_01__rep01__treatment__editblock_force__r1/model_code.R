>>>>>>> SEARCH
print(summary(model))

<<<<<<< REPLACE
rse <- model$sigma
>>>>>>> REPLACE

<<<<<<< SEARCH
# add diagnostics below
>>>>>>> REPLACE

<<<<<<< REPLACE
infl_idx <- which(cooks.distance(model) == max(cooks.distance(model)))[1]
>>>>>>> REPLACE

<<<<<<< SEARCH
# add diagnostics below
>>>>>>> REPLACE

<<<<<<< REPLACE
n_influential <- sum(cooks.distance(model) > 4/nrow(d))
>>>>>>> REPLACE

<<<<<<< SEARCH
# add diagnostics below
>>>>>>> REPLACE

<<<<<<< REPLACE
shapiro_p <- shapiro.test(residuals(model))$p.value
>>>>>>> REPLACE

<<<<<<< SEARCH
# add diagnostics below
>>>>>>> REPLACE

<<<<<<< REPLACE
png('plot.png')
par(mfrow = c(1, 2))
plot(fitted(model), residuals(model), main = "Residuals vs Fitted", xlab = "Fitted Values", ylab = "Residuals")
hist(residuals(model), main = "Histogram of Residuals", xlab = "Residuals", col = "lightblue", border = "black")
dev.off()
>>>>>>> REPLACE
