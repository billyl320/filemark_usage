# Predict Volume and evaluate
d <- trees
model <- lm(Volume ~ Girth + Height, data = d)
# (no evaluation on held-out data)
