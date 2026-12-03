# Load necessary libraries
library(tseries)      # ADF test
library(urca)         # For UECM, cointegration
library(vars)         # Time series handling, though limited use
library(forecast)     # Useful for time series (e.g., plotting, ts conversion)
library(ARDL)         # For auto_ardl, ardl, uecm, etc.
library(dLagM)        # Multipliers, delay plot
library(lmtest)       # bgtest, bptest, resettest
library(nortest)      # Normality testing
library(strucchange)  # Stability (CUSUM)
options(warn = -1)
library(ggplot2)
library(patchwork)

# Load dataset
data <- read.csv("D:/STATISTICS/Final DATA - Research/RICE PMAASHA.csv")
head(data)

# Check column names & missing values
colnames(data)
colSums(is.na(data))

# Convert YEAR column to numeric
data$YEAR <- as.numeric(data$YEAR)

# Transform in time series
rice_ts <- ts(data[ , -1], start = 1990, frequency = 1) 

# Differencing
rice_ts_diff <- diff(rice_ts)

# List of variables to test
vars <- colnames(rice_ts)

# Apply ADF and PP tests
results_rice <- data.frame(
  ADF_Orig = sapply(vars, function(x) round(adf.test(rice_ts[, x], alternative = "stationary")$p.value, 3)),
  PP_Orig  = sapply(vars, function(x) round(pp.test(rice_ts[, x])$p.value, 3)),
  ADF_Diff = sapply(vars, function(x) round(adf.test(rice_ts_diff[, x], alternative = "stationary")$p.value, 3)),
  PP_Diff  = sapply(vars, function(x) round(pp.test(rice_ts_diff[, x])$p.value, 3))
)

print(results_rice)

# Export to CSV
###write.csv(results_rice, "D:/STATISTICS/Final DATA - Research/Rice_PMAASHA_stationarity_tests.csv", row.names = FALSE)


# Lag selection based on AIC using auto_ardl
auto_model <- auto_ardl(Rice ~ MSP + EXPORTS + GDP_AAG + Rain + L_A + S_A + D2,
                        data = data,
                        max_order = 2,    # maximum lags to consider
                        selection = "AIC") # or "BIC", "HQ"

summary(auto_model)

# Summary of the best ARDL model
summary(auto_model$best_model)

# Display selected lag order
auto_model$best_order

# Extract best order
best_lags <- auto_model$best_order

# Convert to data frame
best_lags_df <- as.data.frame(t(best_lags))  # Transpose for better layout

# Save to CSV
###write.csv(best_lags_df, "Rice_PMAASHA_ARDL_best_lag_order.csv", row.names = FALSE)


# Modeling
model1 <- ardl(Rice ~ MSP + EXPORTS + GDP_AAG + Rain + L_A + S_A + D2,
               data = data,
               order = c(1,2,0,1,1,2,1,2) )
summary(model1)

# UECM 
uecm <- uecm(model1)
#summary(uecm)

# Model Plotting (Plot actual vs fitted)
plot(data$Rice, type = 'l', col = 'blue', ylab = 'Rice Production', xlab = 'Year', xaxt = 'n')
lines(fitted(model1), col = 'red')
axis(1, at = 1:nrow(data), labels = data$YEAR)
legend("topleft", legend = c("Actual", "Fitted"), col = c("blue", "red"), lty = 1)

# Perform Bound Test (Cointegration test)
bft <- bounds_f_test(model1, case = 3)
bft$tab

# Perform Bound Test
bft <- bounds_f_test(model1, case = 3)

# Convert the bounds test result table to data frame
bounds_table <- as.data.frame(bft$tab)

# Save the bounds test table
##write.csv(bounds_table, "Rice_PMAASHA_Bounds_Test_Table.csv", row.names = TRUE)

# UECM 
uecm <- uecm(model1)
summary(uecm)

# Existence of cointegration so
# RECM
recm <- recm(uecm, case=3)
summary(recm)

# Extract summary of RECM model
recm_summary <- summary(recm)

# Get coefficient matrix
coef_table <- as.data.frame(recm_summary$coefficients)
colnames(coef_table) <- c("Estimate", "Std_Error", "t_value", "P_value")

# Function to add significance stars
add_stars <- function(p) {
  if (is.na(p)) return("")
  if (p < 0.001) return("***")
  else if (p < 0.01) return("**")
  else if (p < 0.05) return("*")
  else if (p < 0.1) return(".")
  else return("")
}

# Apply star function
coef_table$Significance <- sapply(coef_table$P_value, add_stars)

# Round only numeric columns (excluding p-value)
coef_table$Estimate <- round(coef_table$Estimate, 4)
coef_table$Std_Error <- round(coef_table$Std_Error, 4)
coef_table$t_value <- round(coef_table$t_value, 3)

# Save to CSV (preserving full p-values)
##write.csv(coef_table, "Rice_PMAASHA_RECM_model_summary.csv", row.names = TRUE)


# Residuals plotting (Simplified to one set of diagnostics)
par(mfrow = c(2, 2))
plot(residuals(recm), main = "Residuals")
acf(residuals(recm), main = "ACF of Residuals")
hist(residuals(recm), main = "Histogram of Residuals", xlab = "Residuals")
qqnorm(residuals(recm)); qqline(residuals(uecm))
par(mfrow = c(1, 1))


# Model residuals
residuals_model1 <- residuals(model1)

# 1. Serial Correlation (Ljung-Box)
ljung_box <- Box.test(residuals_model1, lag = 5, type = "Ljung-Box")

# 2. Breusch-Godfrey test
bg <- bgtest(recm)

# 3. Heteroskedasticity Test (Breusch-Pagan)
bp <- bptest(recm)

# 4. RESET Test
recm_lm <- lm(Rice ~ MSP + EXPORTS + GDP_AAG + Rain + L_A + S_A + D2 , data = data)
reset <- resettest(recm_lm)

# 5. Normality Test (Jarque-Bera)
jb <- jarque.bera.test(residuals(recm))


# Combine results into a data frame (fixing the length mismatch)
test_results <- data.frame(
  Test = c("Ljung-Box", "Breusch-Godfrey", "Breusch-Pagan", "RESET", "Jarque-Bera"),
  Statistic = c(
    as.numeric(ljung_box$statistic),
    as.numeric(bg$statistic),
    as.numeric(bp$statistic),
    as.numeric(reset$statistic),
    as.numeric(jb$statistic)
  ),
  P_Value = c(
    ljung_box$p.value,
    bg$p.value,
    bp$p.value,
    reset$p.value,
    jb$p.value
  ),
  DF = c(
    as.numeric(ljung_box$parameter[1]),
    as.numeric(bg$parameter[1]),
    as.numeric(bp$parameter[1]),
    as.numeric(reset$parameter[1]),
    NA  # Jarque-Bera does not provide DF
  )
)

# Export to CSV
##write.csv(test_results, "Rice_PMAASHA_diagnostic_test_results.csv", row.names = FALSE)

# ARDL Model to Linear Model
model1_lm <- to_lm(model1)

par(mfrow = c(1,1))
# Stability check
stability <- efp(resid(model1_lm) ~ 1, type = "OLS-CUSUM")
plot(stability)

# Load required packages
library(ggplot2)

# Step 1: Fit your model (you've already done this)
# model1_lm <- to_lm(model1)

# Step 2: Extract residuals and fitted values
res <- resid(model1_lm)
n <- length(res)
k <- length(coef(model1_lm))  # number of parameters

# Step 3: Calculate cumulative sum of squared residuals
S_t <- cumsum(res^2)
S_T <- sum(res^2)
W_t <- S_t / S_T

# Step 4: Calculate confidence bounds
time <- seq(from = 1, to = n) / n
lower_bound <- time - 0.15
upper_bound <- time + 0.15

# Step 5: Create a data frame for plotting
df <- data.frame(Time = time, Wt = W_t, Lower = lower_bound, Upper = upper_bound)

# Step 6: Plot the CUSUMQ test
ggplot(df, aes(x = Time, y = Wt)) +
  geom_line(color = "black") +
  geom_line(aes(y = Lower), color = "red", linetype = "dashed") +
  geom_line(aes(y = Upper), color = "red", linetype = "dashed") +
  labs(title = "CUSUMQ Test (Manual)", y = "CUSUM of Squares", x = "Time") +
  theme_minimal()

######### PLOT in Image form #########

#png("D:/STATISTICS/Final DATA - Research/Rice_PM-AASHA_Actual_vs_Fitted.png", width = 800, height = 600)
plot(data$Rice, type = 'l', col = 'blue', ylab = 'Rice Production', xlab = 'Year', xaxt = 'n')
lines(fitted(model1), col = 'red')
axis(1, at = 1:nrow(data), labels = data$YEAR)
legend("topleft", legend = c("Actual", "Fitted"), col = c("blue", "red"), lty = 1)
#dev.off()

png("D:/STATISTICS/Final DATA - Research/Rice_PM-AASHA_Residuals_QQ.png", width = 800, height = 800)
par(mfrow = c(2, 2))
plot(residuals(recm), main = "Residuals")
acf(residuals(recm), main = "ACF of Residuals")
hist(residuals(recm), main = "Histogram of Residuals", xlab = "Residuals")
qqnorm(residuals(recm))
qqline(residuals(recm))
par(mfrow = c(1, 1))
dev.off()

# Stability check (CUSUM)
# Run CUSUM test
stability <- efp(resid(model1_lm) ~ 1, type = "OLS-CUSUM")

# Extract test values
cusum_vals <- as.numeric(stability$process)
n_vals <- length(cusum_vals)

# Match with corresponding years (ensure alignment)
years_used <- tail(data$YEAR, n_vals)

# Critical boundary (from asymptotic distribution; 5% significance ~ ±1.143)
boundary <- rep(1.143, n_vals)

# Create data frame for plotting
df_cusum <- data.frame(
  Year = years_used,
  CUSUM = cusum_vals,
  Upper = boundary,
  Lower = -boundary
)

# Plot using ggplot2
plot_cusum <- ggplot(df_cusum, aes(x = Year, y = CUSUM)) +
  geom_line(color = "black", size = 1) +
  geom_line(aes(y = Upper), color = "red", linetype = "dashed") +
  geom_line(aes(y = Lower), color = "red", linetype = "dashed") +
  labs(title = "OLS-CUSUM Test",
       x = "Year", y = "CUSUM Statistic") +
  theme_minimal()

# Extract residuals and compute CUSUMQ values
res <- resid(model1_lm)
n <- length(res)
k <- length(coef(model1_lm))  # number of parameters

S_t <- cumsum(res^2)
S_T <- sum(res^2)
W_t <- S_t / S_T

# Adjust years to match residuals
years_used <- tail(data$YEAR, n)

# Confidence bounds
time <- seq(from = 1, to = n) / n
lower_bound <- time - 0.15
upper_bound <- time + 0.15

# Create data frame for plotting
df <- data.frame(Year = years_used, Wt = W_t, Lower = lower_bound, Upper = upper_bound)

# Plot using ggplot2
library(ggplot2)

plot_cusumq <- ggplot(df, aes(x = Year, y = Wt)) +
  geom_line(color = "black") +
  geom_line(aes(y = Lower), color = "red", linetype = "dashed") +
  geom_line(aes(y = Upper), color = "red", linetype = "dashed") +
  labs(title = "CUSUMQ Test", y = "CUSUM of Squares", x = "Year") +
  theme_minimal()

combined_plot <- plot_cusum / plot_cusumq  # Stacked vertically

#png("D:/STATISTICS/Final DATA - Research/Rice_PM-AASHA_CUSUM_CUSUMQ_Combined.png", width = 1000, height = 800)
print(combined_plot)
#dev.off()
