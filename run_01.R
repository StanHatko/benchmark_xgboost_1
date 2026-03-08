# Run to benchmark various cases.
source("benchmark_xgboost.R")
out_file <- "results_01.csv"

benchmark_xgboost(
  csv_file = out_file, n_rows = 10000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 20000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 50000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 100000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 200000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 500000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 1000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 2000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 10000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 50, max_bin = 256
)
