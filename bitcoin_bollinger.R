library(readr)
crypto_data <- read_csv("crypto_data.csv")
View(crypto_data)

install.packages("TTR")
install.packages("ggplot2")
library(TTR)
library(ggplot2)

# Bollinger Bands on closing price (20‑day window, 2 SD)
bbands <- BollingerBands(crypto_data$Close, n = 20, sd = 2)

# Same Bollinger Band setup, re‑run on Close prices
bbands <- BollingerBands(crypto_data$Close, n = 20, sd = 2)

library(TTR)

# Again computing 20‑day, 2 SD Bollinger Bands on Close
bbands <- BollingerBands(crypto_data$Close, n = 20, sd = 2)
bbands <- BollingerBands(crypto_data$Close, n = 20, sd = 2)

# Alternative Bollinger Bands function from TTR
bbands <- BBands(crypto_data$Close, n = 20, sd = 2)

# Store the upper band separately for reference
crypto_data$UpperBand <- bbands$up
str(bbands)

install.packages("TTR")
install.packages("ggplot2")
install.packages("tidyverse")
library(tidyverse)
library(TTR)

# Bollinger Bands on Close using 20‑day MA and 2 SD
bbands <- BBands(crypto_data$Close, n = 20, sd = 2)

library(readr)
crypto_data <- read_csv("crypto_data.csv")
View(crypto_data)

# Recalculate the same Bollinger setup on closing prices
bbands <- BBands(crypto_data$Close, n = 20, sd = 2)

crypto_data <- cbind(crypto_data, bbands)

# Column to record what the strategy is doing each day
crypto_data$Signal <- NA

# Mark days where price drops below lower band as “Buy”
crypto_data$Signal[crypto_data$Close < crypto_data$dn] <- "Buy"

# Mark days where price moves above upper band as “Sell”
crypto_data$Signal[crypto_data$Close > crypto_data$up] <- "Sell"

# Track current position: 0 = flat, 1 = long, -1 = short
crypto_data$Position <- 0
crypto_data$Position[crypto_data$Signal == "Buy"]  <- 1
crypto_data$Position[crypto_data$Signal == "Sell"] <- -1

# Visualize closing price together with Bollinger Bands
ggplot(crypto_data, aes(x = Date)) +
  geom_line(aes(y = Close), color = "blue", size = 1) +   # price series
  geom_line(aes(y = up),   color = "red",   linetype = "dashed") +   # upper band
  geom_line(aes(y = dn),   color = "green", linetype = "dashed") +   # lower band
  labs(title = "Bollinger Bands Strategy", x = "Date", y = "Price") +
  theme_minimal()

head(crypto_data)

# One more Bollinger Bands calculation on the same series
bbands <- BBands(crypto_data$Close, n = 20, sd = 2)

install.package("TTR")
install.packages("TTR")
install.packages("TTR")

library(tidyverse)

# Repeat of the 20‑day, 2 SD Bollinger Bands on Close
bbands <- BBands(crypto_data$Close, n = 20, sd = 2)

install.packages("TTR")
install.packages("ggplot2")
install.packages("tidyverse")
library(tidyverse)
library(TTR)

# Same Bollinger configuration for the closing prices
bbands <- BBands(crypto_data$Close, n = 20, sd = 2)

library(readr)
crypto_data <- read_csv("crypto_data.csv")
View(crypto_data)

# Re‑attach 20‑day, 2 SD Bollinger Bands to the dataset
bbands <- BBands(crypto_data$Close, n = 20, sd = 2)
crypto_data <- cbind(crypto_data, bbands)

# Column to store what the strategy suggests
crypto_data$Signal <- NA

# Days below lower band tagged as “Buy”
crypto_data$Signal[crypto_data$Close < crypto_data$dn] <- "Buy"

# Days above upper band tagged as “Sell”
crypto_data$Signal[crypto_data$Close > crypto_data$up] <- "Sell"

# Position variable: 0 (no trade), 1 (bought), -1 (sold)
crypto_data$Position <- 0
crypto_data$Position[crypto_data$Signal == "Buy"]  <- 1
crypto_data$Position[crypto_data$Signal == "Sell"] <- -1

# Plot price + Bollinger Bands for the updated data
ggplot(crypto_data, aes(x = Date)) +
  geom_line(aes(y = Close), color = "blue", size = 1) +   # price
  geom_line(aes(y = up),   color = "red",   linetype = "dashed") +   # upper band
  geom_line(aes(y = dn),   color = "green", linetype = "dashed") +   # lower band
  labs(title = "Bollinger Bands Strategy", x = "Date", y = "Price") +
  theme_minimal()

head(crypto_data)

# Final Bollinger Bands run on the closing prices
bbands <- BBands(crypto_data$Close, n = 20, sd = 2)
