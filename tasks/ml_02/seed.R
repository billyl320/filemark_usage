# Predict Volume and evaluate on held-out data
d <- trees
model <- lm(Volume ~ Girth + Height, data = d)
# evaluation goes here
