# BIO2105: Chapter 9 - Regression Analysis
# Correlation, Simple Linear Regression, and Residual Diagnostics
# Author: Wishel Adrienne T. Anthony | Section: 4
# Datasets: trees and women (built into base R)
# Run this script top to bottom, or source() it.

## ---- part1-task1 ----------------------------------------
# Load built-in dataset
data(trees)

# Inspect first few rows, structure, and summary statistics
head(trees)
str(trees)
summary(trees[, c("Girth", "Volume")])

## ---- part1-task2 ----------------------------------------
# Fit simple linear regression model
tree_model <- lm(Volume ~ Girth, data = trees)

# Create scatter plot with OLS regression line
plot(trees$Girth, trees$Volume,
     xlab = "Tree Girth (inches)",
     ylab = "Timber Volume (cubic feet)",
     main = "Black Cherry Trees: Girth vs. Timber Volume (n = 31)",
     pch = 19, col = "steelblue", cex = 1.2)

grid(col = "gray80")
abline(tree_model, col = "darkorange", lwd = 2)

legend("topleft",
       legend = c("Observed Trees", "OLS Regression Line"),
       pch = c(19, NA),
       lty = c(NA, 1),
       col = c("steelblue", "darkorange"),
       lwd = c(NA, 2))

## ---- part1-task3 ----------------------------------------
# Built-in Pearson correlation
r_builtin <- cor(trees$Girth, trees$Volume)
print(paste("Built-in correlation r =", round(r_builtin, 4)))

# Manual calculation using standardized units
n <- nrow(trees)
x_bar <- mean(trees$Girth)
y_bar <- mean(trees$Volume)
s_x <- sd(trees$Girth)
s_y <- sd(trees$Volume)

r_manual <- (1 / (n - 1)) * sum(((trees$Girth - x_bar) / s_x) * ((trees$Volume - y_bar) / s_y))
print(paste("Manual correlation r   =", round(r_manual, 4)))

# Significance test for correlation
cor.test(trees$Girth, trees$Volume)

## ---- part1-task4 ----------------------------------------
# Convert units (linear scaling with positive constants)
girth_cm <- 2.54 * trees$Girth
volume_L <- 28.3168 * trees$Volume

# Compare correlation before and after unit conversion
r_metric <- cor(girth_cm, volume_L)

print(paste("Original r (in, ft^3):", round(r_builtin, 4)))
print(paste("Metric r   (cm, L)   :", round(r_metric, 4)))
print(paste("Absolute difference  :", abs(r_builtin - r_metric)))

# Slope after unit conversion (to show the slope is NOT invariant)
b1_metric <- coef(lm(volume_L ~ girth_cm))[2]
print(paste("Original slope b1 (ft^3 per in):", round(coef(tree_model)[2], 4)))
print(paste("Metric slope b1 (L per cm)     :", round(b1_metric, 4)))

## ---- part1-task5 ----------------------------------------
# Extract model coefficients
coeffs <- coef(tree_model)
b0 <- coeffs[1]
b1 <- coeffs[2]
print(round(coeffs, 4))

# Verify slope relationship with r: b1 = r * (s_y / s_x)
b1_from_r <- r_builtin * (s_y / s_x)
print(paste("Slope from lm()        :", round(b1, 4)))
print(paste("Slope from r*(s_y/s_x) :", round(b1_from_r, 4)))

# Verify regression line passes through (x_bar, y_bar)
y_hat_at_xbar <- b0 + b1 * x_bar
print(paste("Sample mean y_bar      :", round(y_bar, 4)))
print(paste("Predicted y at x_bar   :", round(y_hat_at_xbar, 4)))

## ---- part1-task6 ----------------------------------------
r_squared <- summary(tree_model)$r.squared
print(paste("R-squared from summary():", round(r_squared, 4)))
print(paste("r^2 from correlation   :", round(r_builtin^2, 4)))

## ---- part1-task7 ----------------------------------------
# Full regression summary and 95% CI for parameters
summary(tree_model)
round(confint(tree_model, level = 0.95), 4)

# New girth values for prediction
new_trees <- data.frame(Girth = c(10, 14, 18))

# 95% Confidence Interval for MEAN volume
ci_mean <- predict(tree_model, newdata = new_trees, interval = "confidence", level = 0.95)
print("95% Confidence Intervals (Mean Response):")
print(round(ci_mean, 4))

# 95% Prediction Interval for INDIVIDUAL tree volume
pi_indiv <- predict(tree_model, newdata = new_trees, interval = "prediction", level = 0.95)
print("95% Prediction Intervals (Individual Response):")
print(round(pi_indiv, 4))

# Interval widths at Girth = 14 inches
width_ci <- ci_mean[2, "upr"] - ci_mean[2, "lwr"]
width_pi <- pi_indiv[2, "upr"] - pi_indiv[2, "lwr"]
print(paste("CI width at Girth = 14:", round(width_ci, 4)))
print(paste("PI width at Girth = 14:", round(width_pi, 4)))

## ---- part2-task8 ----------------------------------------
data(women)
head(women)

women_model <- lm(weight ~ height, data = women)
summary(women_model)

plot(women$height, women$weight,
     xlab = "Height (inches)",
     ylab = "Weight (lbs)",
     main = "American Women (Ages 30-39): Height vs. Weight (n = 15)",
     pch = 19, col = "steelblue", cex = 1.2)
grid(col = "gray80")
abline(women_model, col = "darkorange", lwd = 2)
legend("topleft",
       legend = c("Observed Data", "OLS Regression Line"),
       pch = c(19, NA), lty = c(NA, 1),
       col = c("steelblue", "darkorange"), lwd = c(NA, 2))

## ---- part2-task9 ----------------------------------------
# Built-in ANOVA table
anova(women_model)

# Manual sum of squares calculation using fitted() and residuals()
y_obs  <- women$weight
y_hat  <- fitted(women_model)
res    <- residuals(women_model)
y_mean <- mean(y_obs)

ss_total <- sum((y_obs - y_mean)^2)
ss_reg   <- sum((y_hat - y_mean)^2)
ss_error <- sum(res^2)

print(paste("SS_Total             :", round(ss_total, 4)))
print(paste("SS_Reg               :", round(ss_reg, 4)))
print(paste("SS_Error             :", round(ss_error, 4)))
print(paste("SS_Reg + SS_Error    :", round(ss_reg + ss_error, 4)))
print(paste("R^2 = SS_Reg/SS_Total:", round(ss_reg / ss_total, 4)))

# Verify F = t^2
f_value <- anova(women_model)$"F value"[1]
t_value <- summary(women_model)$coefficients["height", "t value"]
print(paste("F from ANOVA :", round(f_value, 4)))
print(paste("t^2 (slope)  :", round(t_value^2, 4)))

## ---- part2-task10 ----------------------------------------
# 2x2 standard R diagnostic panel
par(mfrow = c(2, 2))
plot(women_model)
par(mfrow = c(1, 1))

# Dedicated Residuals vs. Fitted plot with zero reference line
plot(fitted(women_model), residuals(women_model),
     xlab = "Fitted Values (lbs)",
     ylab = "Residuals (lbs)",
     main = "Residuals vs. Fitted Values (women_model)",
     pch = 19, col = "steelblue", cex = 1.2)
grid(col = "gray80")
abline(h = 0, col = "red", lty = 2, lwd = 2)

# Dedicated Normal Q-Q plot of the residuals
qqnorm(residuals(women_model),
       main = "Normal Q-Q Plot of Residuals (women_model)",
       xlab = "Theoretical Quantiles",
       ylab = "Sample Quantiles (Residuals)",
       pch = 19, col = "steelblue", cex = 1.2)
qqline(residuals(women_model), col = "red", lty = 2, lwd = 2)
