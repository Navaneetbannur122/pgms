# -------------------------------
# Step 1: Create a Sample Vector
# -------------------------------
numbers <- c(2, 4, 6, 4, 8, 4, 10, 12)

cat("Given Numbers:\n")
print(numbers)

# -------------------------------
# Step 2: Calculate Mean
# -------------------------------
mean_value <- mean(numbers)
cat("\nMean:\n")
print(mean_value)

# -------------------------------
# Step 3: Calculate Median
# -------------------------------
median_value <- median(numbers)
cat("\nMedian:\n")
print(median_value)

# -------------------------------
# Step 4: Calculate Mode (Simple Version)
# -------------------------------
get_mode <- function(v) {
  freq <- table(v)
  max_freq <- max(freq)
  
  # If all values occur once, no mode
  if (max_freq == 1) {
    return(NA)
  }
  
  # Return all values that appear most often
  modes <- as.numeric(names(freq)[freq == max_freq])
  return(modes)
}

mode_value <- get_mode(numbers)
cat("\nMode:\n")
print(mode_value)