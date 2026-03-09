# Run to benchmark various cases.
source("benchmark_xgboost.R")
out_file <- "results_04.csv"

benchmark_xgboost(
  csv_file = out_file, n_rows = 100000,
  n_float = 30, n_int = 30, n_log = 30, n_cat = 30, n_levels_cat = 10,
  use_quantile_dmatrix = TRUE, nrounds = 50, max_bin = 256,
  hyperparams = list(eta = 0.3, max_depth = 16, max_cat_to_onehot = 2, max_cat_threshold = 256)
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 200000,
  n_float = 30, n_int = 30, n_log = 30, n_cat = 30, n_levels_cat = 10,
  use_quantile_dmatrix = TRUE, nrounds = 50, max_bin = 256,
  hyperparams = list(eta = 0.3, max_depth = 16, max_cat_to_onehot = 2, max_cat_threshold = 256)
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 400000,
  n_float = 30, n_int = 30, n_log = 30, n_cat = 30, n_levels_cat = 10,
  use_quantile_dmatrix = TRUE, nrounds = 50, max_bin = 256,
  hyperparams = list(eta = 0.3, max_depth = 16, max_cat_to_onehot = 2, max_cat_threshold = 256)
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 600000,
  n_float = 30, n_int = 30, n_log = 30, n_cat = 30, n_levels_cat = 10,
  use_quantile_dmatrix = TRUE, nrounds = 50, max_bin = 256,
  hyperparams = list(eta = 0.3, max_depth = 16, max_cat_to_onehot = 2, max_cat_threshold = 256)
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 800000,
  n_float = 30, n_int = 30, n_log = 30, n_cat = 30, n_levels_cat = 10,
  use_quantile_dmatrix = TRUE, nrounds = 50, max_bin = 256,
  hyperparams = list(eta = 0.3, max_depth = 16, max_cat_to_onehot = 2, max_cat_threshold = 256)
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 1000000,
  n_float = 30, n_int = 30, n_log = 30, n_cat = 30, n_levels_cat = 10,
  use_quantile_dmatrix = TRUE, nrounds = 50, max_bin = 256,
  hyperparams = list(eta = 0.3, max_depth = 16, max_cat_to_onehot = 2, max_cat_threshold = 256)
)
