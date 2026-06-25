# templates.R — parametric, MULTI-ISSUE task templates.
#
# Each task bundles several independent required changes so that (a) there is
# room for partial completion (partial-credit score) and (b) FileMark's
# line-anchored enumeration can plausibly help a model address every item.
#
# A builder returns:
#   list(task_type, plotting, task_instruction, seed_lines, changes, validate_code)
# where `changes` is a list of items list(start_line, end_line, feedback, control_item)
# and validate_code defines check(env) -> list(pass, reason, n_pass, n_total).

PLOT_INSTRUCTION <- "Save the resulting plot to a file named 'plot.png' in the current working directory (e.g., png('plot.png'); ...; dev.off())."

# Build validator source from a list of checks (each: list(expr=<R code str>, reason=)).
make_validator <- function(checks, preamble = character(0)) {
  lines <- c(
    "check <- function(env) {",
    "  g  <- function(nm) get(nm, envir = env)",
    "  ex <- function(nm) exists(nm, envir = env)",
    "  .cks <- list()",
    "  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)",
    paste0("  ", preamble)
  )
  for (ck in checks) {
    lines <- c(lines, sprintf("  .add(tryCatch(%s, error = function(e) FALSE), %s)",
                              ck$expr, encodeString(ck$reason, quote = "\"")))
  }
  c(lines,
    "  .ok <- vapply(.cks, function(x) x$ok, logical(1))",
    "  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))",
    "  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),",
    "       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))",
    "}")
}

# ---------------------------------------------------------------------------
# STAT composite: add a predictor, store a full summary, store adjusted R^2
# ---------------------------------------------------------------------------
tmpl_stat <- function(p) {
  seed <- c(
    sprintf("# Linear modeling for %s", p$dataset),
    sprintf("d <- %s", p$dataset),
    sprintf("model <- lm(%s ~ %s, data = d)", p$response, p$pred1),
    "print(coef(model))"
  )
  changes <- list(
    list(start_line = 3L, end_line = 3L,
         feedback = sprintf("This model omits an important predictor. Add '%s' so the formula is %s ~ %s + %s.",
                            p$pred2, p$response, p$pred1, p$pred2),
         control_item = sprintf("Add predictor '%s' to the model (formula %s ~ %s + %s).",
                                p$pred2, p$response, p$pred1, p$pred2)),
    list(start_line = 4L, end_line = 4L,
         feedback = "Printing only coefficients is insufficient. Replace this with storing summary(model) in a variable named 'model_summary' and printing it.",
         control_item = "Store summary(model) in a variable 'model_summary' and print it (instead of only coefficients)."),
    list(start_line = 4L, end_line = 4L,
         feedback = "Also extract the adjusted R-squared and store it in a variable named 'adj_r2'.",
         control_item = "Store the model's adjusted R-squared in a variable named 'adj_r2'.")
  )
  validate <- make_validator(list(
    list(expr = "ex('model') && inherits(g('model'), 'lm')", reason = "model missing or not lm"),
    list(expr = sprintf("all(c('%s','%s','%s') %%in%% all.vars(formula(g('model'))))",
                        p$response, p$pred1, p$pred2), reason = "formula missing required terms"),
    list(expr = "length(coef(g('model'))) >= 3", reason = "fewer than 3 coefficients"),
    list(expr = "ex('model_summary') && inherits(g('model_summary'), 'summary.lm')", reason = "model_summary missing/not summary.lm"),
    list(expr = "ex('adj_r2') && is.numeric(g('adj_r2')) && is.finite(g('adj_r2'))", reason = "adj_r2 missing/not finite"),
    list(expr = "abs(g('adj_r2') - summary(g('model'))$adj.r.squared) < 1e-6", reason = "adj_r2 value incorrect")
  ))
  list(task_type = "stat", plotting = FALSE, task_instruction = "",
       seed_lines = seed, changes = changes, validate_code = validate)
}

# ---------------------------------------------------------------------------
# ML composite: train/test split + test RMSE + baseline RMSE + n_test
# ---------------------------------------------------------------------------
tmpl_ml <- function(p) {
  seed <- c(
    sprintf("# Predict %s and evaluate on held-out data", p$response),
    sprintf("d <- %s", p$dataset),
    sprintf("model <- lm(%s ~ %s, data = d)", p$response, p$pred1),
    "# evaluation goes here"
  )
  changes <- list(
    list(start_line = 3L, end_line = 4L,
         feedback = "Evaluate honestly: with set.seed(1), split the rows ~70% train / 30% test, fit 'model' on the TRAINING set only, predict on the test set, and store the held-out RMSE in a variable named 'test_rmse'.",
         control_item = "Use set.seed(1) and a 70/30 train/test split; fit 'model' on train; store the test-set RMSE in 'test_rmse'."),
    list(start_line = 4L, end_line = 4L,
         feedback = "Also compute a baseline RMSE on the test set from predicting the training-set mean of the response, stored in a variable named 'baseline_rmse'.",
         control_item = "Compute a baseline test RMSE using the training mean of the response, stored in 'baseline_rmse'."),
    list(start_line = 4L, end_line = 4L,
         feedback = "Also store the number of test-set observations in a variable named 'n_test'.",
         control_item = "Store the number of test observations in 'n_test'.")
  )
  validate <- make_validator(list(
    list(expr = "ex('test_rmse') && is.finite(g('test_rmse')) && g('test_rmse') > 0", reason = "test_rmse missing/invalid"),
    list(expr = "ex('baseline_rmse') && is.finite(g('baseline_rmse')) && g('baseline_rmse') > 0", reason = "baseline_rmse missing/invalid"),
    list(expr = "ex('n_test') && is.numeric(g('n_test')) && g('n_test') > 0", reason = "n_test missing/invalid"),
    list(expr = "ex('model') && inherits(g('model'),'lm') && length(residuals(g('model'))) < nrow(get(p_dataset))",
         reason = "model not fit on a training subset")
  ), preamble = sprintf("p_dataset <- '%s'", p$dataset))
  list(task_type = "ml", plotting = FALSE, task_instruction = "",
       seed_lines = seed, changes = changes, validate_code = validate)
}

# ---------------------------------------------------------------------------
# PIPELINE composite: NA-aware mean + NA-aware sd + a base-R plot to plot.png
# ---------------------------------------------------------------------------
tmpl_pipe <- function(p) {
  seed <- c(
    sprintf("# Summaries and EDA for %s", p$dataset),
    sprintf("d <- %s", p$dataset),
    sprintf("col_mean <- mean(d$%s)", p$col),
    "print(col_mean)",
    "# TODO: add a visualization"
  )
  changes <- list(
    list(start_line = 3L, end_line = 3L,
         feedback = sprintf("If column '%s' has missing values, mean(d$%s) returns NA. Handle missing values (e.g., na.rm = TRUE) so 'col_mean' is the mean of the available data.",
                            p$col, p$col),
         control_item = sprintf("Make 'col_mean' the mean of column '%s' ignoring missing values (na.rm).", p$col)),
    list(start_line = 4L, end_line = 4L,
         feedback = sprintf("Also compute the standard deviation of '%s' (ignoring missing values) and store it in a variable named 'col_sd'.", p$col),
         control_item = sprintf("Store the NA-aware standard deviation of '%s' in 'col_sd'.", p$col)),
    list(start_line = 5L, end_line = 5L,
         feedback = sprintf("Add the missing visualization: a base-R histogram of d$%s (no ggplot2), saved to plot.png.", p$col),
         control_item = sprintf("Create a base-R histogram of d$%s and save it to plot.png.", p$col))
  )
  validate <- make_validator(list(
    list(expr = "ex('col_mean') && is.finite(g('col_mean')) && abs(g('col_mean') - tmean) < 1e-6", reason = "col_mean missing/incorrect"),
    list(expr = "ex('col_sd') && is.finite(g('col_sd')) && abs(g('col_sd') - tsd) < 1e-6", reason = "col_sd missing/incorrect"),
    list(expr = "file.exists('plot.png') && file.info('plot.png')$size > 0", reason = "plot.png missing/empty")
  ), preamble = c(sprintf("tmean <- mean(%s$%s, na.rm = TRUE)", p$dataset, p$col),
                  sprintf("tsd <- sd(%s$%s, na.rm = TRUE)", p$dataset, p$col)))
  list(task_type = "pipeline", plotting = TRUE, task_instruction = PLOT_INSTRUCTION,
       seed_lines = seed, changes = changes, validate_code = validate)
}

# ---------------------------------------------------------------------------
# Registry + parameter grids
# ---------------------------------------------------------------------------
build_template_specs <- function() {
  specs <- list()
  counter <- 0L
  add <- function(id, builder, grid) {
    for (i in seq_len(nrow(grid))) {
      p <- as.list(grid[i, , drop = FALSE])
      specs[[length(specs) + 1L]] <<- list(
        template_id = id,
        params = lapply(p, function(v) if (is.factor(v)) as.character(v) else v),
        builder = builder)
    }
  }

  add("stat", tmpl_stat, data.frame(
    dataset  = c("mtcars","mtcars","trees","airquality","mtcars","attitude","airquality","iris"),
    response = c("mpg","mpg","Volume","Ozone","qsec","rating","Wind","Sepal.Length"),
    pred1    = c("wt","disp","Girth","Wind","wt","complaints","Temp","Petal.Length"),
    pred2    = c("hp","hp","Height","Temp","hp","learning","Solar.R","Petal.Width"),
    stringsAsFactors = FALSE))

  add("ml", tmpl_ml, data.frame(
    dataset  = c("mtcars","trees","airquality","attitude","mtcars","iris","trees","attitude"),
    response = c("mpg","Volume","Temp","rating","qsec","Sepal.Length","Volume","rating"),
    pred1    = c("wt + hp","Girth + Height","Wind + Solar.R","complaints + learning",
                 "wt + hp","Petal.Length + Petal.Width","Girth","complaints"),
    stringsAsFactors = FALSE))

  add("pipe", tmpl_pipe, data.frame(
    dataset = c("airquality","airquality","mtcars","iris","trees","faithful","attitude","cars"),
    col     = c("Ozone","Solar.R","mpg","Sepal.Length","Volume","eruptions","rating","dist"),
    stringsAsFactors = FALSE))

  specs
}
