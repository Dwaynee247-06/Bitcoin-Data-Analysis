# --- Bitcoin Bollinger Bands strategy ---

library(readr)
library(TTR)
library(ggplot2)
library(dplyr)

# Load data
crypto_data <- read_csv("crypto_data.csv")

# Calculate Bollinger Bands (20‑day MA, 2 SD)
bbands <- BBands(crypto_data$Close, n = 20, sd = 2)

# Attach bands to data
crypto_data <- cbind(crypto_data, bbands)

# Trading signals
crypto_data$Signal <- NA
crypto_data$Signal[crypto_data$Close < crypto_data$dn] <- "Buy"
crypto_data$Signal[crypto_data$Close > crypto_data$up] <- "Sell"

# Position: 1 = long, -1 = short, 0 = flat
crypto_data$Position <- 0
crypto_data$Position[crypto_data$Signal == "Buy"]  <- 1
crypto_data$Position[crypto_data$Signal == "Sell"] <- -1

# Plot price with Bollinger Bands
ggplot(crypto_data, aes(x = Date)) +
  geom_line(aes(y = Close), color = "blue", size = 1) +
  geom_line(aes(y = up), color = "red",   linetype = "dashed") +
  geom_line(aes(y = dn), color = "green", linetype = "dashed") +
  labs(
    title = "Bitcoin Bollinger Bands Strategy",
    x = "Date",
    y = "Price"
  ) +
  theme_minimal()
