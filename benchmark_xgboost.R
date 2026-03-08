# Benchmark time for XGBoost, with various data sizes and hyperparameters.
library(data.table)
library(xgboost)

# Function to generate random synthetic data.table
generate_synthetic_data <- function(n_rows, n_float = 0, n_int = 0, n_log = 0, n_cat = 0, n_levels_cat = 5) {
  total_cols <- n_float + n_int + n_log + n_cat
  if (total_cols == 0) stop("At least one column type must be specified.")

  dt <- data.table(matrix(nrow = n_rows, ncol = total_cols))

  col_idx <- 1

  # Float columns
  for (i in seq_len(n_float)) {
    set(dt, j = col_idx, value = rnorm(n_rows))
    col_idx <- col_idx + 1
  }

  # Integer columns
  for (i in seq_len(n_int)) {
    set(dt, j = col_idx, value = sample(1:100, n_rows, replace = TRUE))
    col_idx <- col_idx + 1
  }

  # Logical columns
  for (i in seq_len(n_log)) {
    set(dt, j = col_idx, value = sample(c(TRUE, FALSE), n_rows, replace = TRUE))
    col_idx <- col_idx + 1
  }

  # Categorical columns
  for (i in seq_len(n_cat)) {
    levels <- paste("level", 1:n_levels_cat, sep = "_")
    set(dt, j = col_idx, value = factor(sample(levels, n_rows, replace = TRUE)))
    col_idx <- col_idx + 1
  }

  setnames(dt, paste("col", 1:total_cols, sep = "_"))
  return(dt)
}

# Main function to measure times and append to CSV
benchmark_xgboost <- function(
  csv_file,
  n_rows,
  n_float = 0,
  n_int = 0,
  n_log = 0,
  n_cat = 0,
  n_levels_cat = 5,
  label_type = "regression",
  use_quantile_dmatrix = FALSE,
  nrounds = 10,
  eta = 0.3,
  max_depth = 6,
  max_bin = 256,
  model_file = "/tmp/xgboost_model.ubj"
) {
  # Data creation
  time_data <- system.time({
    dt <- generate_synthetic_data(n_rows, n_float, n_int, n_log, n_cat, n_levels_cat)
  })[3] # Elapsed time

  # Create random labels
  time_labels <- system.time({
    if (label_type == "regression") {
      labels <- rnorm(n_rows)
      objective <- "reg:squarederror"
    } else if (label_type == "classification") {
      labels <- sample(0:1, n_rows, replace = TRUE)
      objective <- "binary:logistic"
    } else {
      stop("Invalid label_type. Use 'regression' or 'classification'.")
    }
  })[3]

  # Create random instance weights
  time_weights <- system.time({
    weights <- runif(n_rows, min = 0.5, max = 1.5)
  })[3]

  # Create DMatrix
  time_dmatrix <- system.time({
    if (use_quantile_dmatrix) {
      dmatrix <- xgb.QuantileDMatrix(
        data = dt,
        label = labels,
        weight = weights,
        max_bin = max_bin,
      )
    } else {
      dmatrix <- xgb.DMatrix(
        data = dt,
        label = labels,
        weight = weights
      )
    }
  })[3]

  # Hyperparams list
  hyperparams <- list(
    eta = eta,
    max_depth = max_depth
  )
  if (!use_quantile_dmatrix) {
    hyperparams$max_bin <- max_bin
  }

  # Train model
  time_train <- system.time({
    model <- xgb.train(
      params = hyperparams,
      data = dmatrix,
      nrounds = nrounds
    )
  })[3]

  # Save model
  time_save <- system.time({
    xgb.save(model, model_file)
  })[3]

  # Prepare data to append
  result <- data.table(
    n_rows = n_rows,
    n_float = n_float,
    n_int = n_int,
    n_log = n_log,
    n_cat = n_cat,
    n_levels_cat = n_levels_cat,
    label_type = label_type,
    use_quantile_dmatrix = use_quantile_dmatrix,
    nrounds = nrounds,
    eta = eta,
    max_depth = max_depth,
    max_bin = max_bin,
    objective = objective,
    time_data_creation = time_data,
    time_labels_creation = time_labels,
    time_weights_creation = time_weights,
    time_dmatrix_creation = time_dmatrix,
    time_training = time_train,
    time_saving = time_save
  )

  # Append to CSV
  if (file.exists(csv_file)) {
    fwrite(result, csv_file, append = TRUE)
  } else {
    fwrite(result, csv_file)
  }

  return(result) # Return the results for inspection
}

# Example usage:
# benchmark_xgboost("benchmark_results.csv", n_rows = 10000, n_float = 5, n_int = 3, n_log = 2, n_cat = 4)