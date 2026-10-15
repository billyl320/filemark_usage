<<<<<<< 
print(summary(model))
=======
print(summary(model))
rse <- model$sigma
>>>>>>> 

<<<<<<< 
print(summary(model))
=======
print(summary(model))
infl_idx <- which(cooks.distance(model) == max(cooks.distance(model)))[1]
>>>>>>> 

<<<<<<< 
print(summary(model))
=======
print(summary(model))
n_influential <- sum(cooks.distance(model) > 4/nrow(d))
>>>>>>> 

<<<<<<< 
print(summary(model))
=======
print(summary(model))
shapiro_p <- shapiro.test(residuals(model))$p.value
>>>>>>> 

<<<<<<< # add diagnostics below
plot(fitted(model), residuals(model))
dev.off()
png('plot.png')
plot(fitted(model), residuals(model))
dev.off()
>>>>>>> 
