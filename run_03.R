# Run to benchmark various cases.
source("benchmark_xgboost.R")
out_file <- "results_03.csv"

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = TRUE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = TRUE, nrounds = 100, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 100, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = TRUE, nrounds = 150, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 150, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = TRUE, nrounds = 200, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 200, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = TRUE, nrounds = 250, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = FALSE, nrounds = 250, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 10,
  use_quantile_dmatrix = TRUE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 20, n_int = 10, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = TRUE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 20, n_log = 10, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = TRUE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 10, n_log = 20, n_cat = 10, n_levels_cat = 5,
  use_quantile_dmatrix = TRUE, nrounds = 50, max_bin = 256
)

benchmark_xgboost(
  csv_file = out_file, n_rows = 5000000,
  n_float = 10, n_int = 10, n_log = 10, n_cat = 20, n_levels_cat = 5,
  use_quantile_dmatrix = TRUE, nrounds = 50, max_bin = 256
)
