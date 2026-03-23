# --- Helper functions for sequences ---

seq_mean <- function(seq) {
  sum(seq) / length(seq)
}

seq_median <- function(seq) {
  seq <- sort(seq)
  n   <- length(seq)
  if (n %% 2 == 0) {
    (seq[n / 2] + seq[(n / 2) + 1]) / 2
  } else {
    seq[(n + 1) / 2]
  }
}

seq_sd <- function(seq) {
  n    <- length(seq)
  mean <- seq_mean(seq)
  ss   <- sum(seq^2)
  sqrt((ss / n) - mean^2)
}

seq_mode <- function(seq) {
  high_count <- 0
  Mode       <- NA
  for (num in unique(seq)) {
    Count <- sum(seq == num)
    if (Count > high_count) {
      high_count <- Count
      Mode       <- num
    }
  }
  Mode
}
