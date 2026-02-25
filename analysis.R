# ============================================================
# Git Practice - Linear Regression Analysis
# Dataset: mtcars (built into R)
# ============================================================

# --- Load data ---
data(mtcars)

# --- Explore the data ---
head(mtcars)
summary(mtcars)

# --- Simple linear regression: mpg predicted by displacement ---
model1 <- lm(mpg ~ disp, data = mtcars)
summary(model1)

# --- Plot the relationship ---
plot(mtcars$disp, mtcars$mpg,

    
     main = "MPG vs Displacement - Branch B",

     xlab = "Displacement",
     ylab = "Miles Per Gallon",
     pch = 19, col = "steelblue")
abline(model1, col = "red", lwd = 2)

# --- Add horsepower to the model ---
model2 <- lm(mpg ~ disp + hp, data = mtcars)
summary(model2)

# --- Add cylinders to the model ---
model3 <- lm(mpg ~ disp + hp + cyl, data = mtcars)
summary(model3)

