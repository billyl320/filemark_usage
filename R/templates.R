# templates.R — parametric task templates.
#
# Each template is a builder function of a parameter row that returns a spec:
#   list(
#     task_type        = "stat" | "ml" | "pipeline",
#     plotting         = logical,
#     task_instruction = character(1)  # shown identically in BOTH arms (part of task spec)
#     seed_lines       = character()   # the flawed/incomplete seed.R, one element per line
#     changes          = list(of items: list(start_line, end_line, feedback, control_item))
#     validate_code    = character()   # defines check <- function(env) -> list(pass=, reason=)
#   )
#
# `selected_text` for FileMark is derived in gen_tasks.R from seed_lines[start:end].
# `feedback` = targeted FileMark wording; `control_item` = same change as a holistic bullet.
# Both must describe the SAME change (content parity is asserted downstream).

# Shared instruction text for plotting tasks (identical across arms).
PLOT_INSTRUCTION <- "Save the resulting plot to a file named 'plot.png' in the current working directory (e.g., via png('plot.png'); ...; dev.off())."

# ---------------------------------------------------------------------------
# STAT 1: linear model missing a predictor
# ---------------------------------------------------------------------------
tmpl_stat_addvar <- function(p) {
  seed <- c(
    sprintf("# Fit a linear model for %s", p$dataset),
    sprintf("d <- %s", p$dataset),
    sprintf("model <- lm(%s ~ %s, data = d)", p$response, p$pred1),
    "print(coef(model))"
  )
  changes <- list(list(
    start_line = 3L, end_line = 3L,
    feedback = sprintf("The model omits an important predictor. Add '%s' so the formula is %s ~ %s + %s.",
                       p$pred2, p$response, p$pred1, p$pred2),
    control_item = sprintf("Add the predictor '%s' to the linear model (response %s, predictors %s and %s).",
                           p$pred2, p$response, p$pred1, p$pred2)
  ))
  validate <- c(
    "check <- function(env) {",
    "  if (!exists('model', envir = env)) return(list(pass = FALSE, reason = 'no model object'))",
    "  m <- get('model', envir = env)",
    "  if (!inherits(m, 'lm')) return(list(pass = FALSE, reason = 'model is not lm'))",
    "  vars <- all.vars(formula(m))",
    sprintf("  need <- c('%s', '%s', '%s')", p$response, p$pred1, p$pred2),
    "  if (!all(need %in% vars)) return(list(pass = FALSE, reason = 'formula missing required terms'))",
    "  if (length(coef(m)) < 3) return(list(pass = FALSE, reason = 'too few coefficients'))",
    "  list(pass = TRUE, reason = 'ok')",
    "}"
  )
  list(task_type = "stat", plotting = FALSE, task_instruction = "",
       seed_lines = seed, changes = changes, validate_code = validate)
}

# ---------------------------------------------------------------------------
# STAT 2: glm with the wrong family for a binary outcome
# ---------------------------------------------------------------------------
tmpl_stat_glmfamily <- function(p) {
  seed <- c(
    sprintf("# Logistic-style model for binary outcome '%s'", p$response),
    sprintf("d <- %s", p$dataset),
    sprintf("d$%s <- as.integer(%s)", p$response, p$binexpr),
    sprintf("model <- glm(%s ~ %s, data = d, family = gaussian)", p$response, p$pred1),
    "print(coef(model))"
  )
  changes <- list(list(
    start_line = 4L, end_line = 4L,
    feedback = "The outcome is binary (0/1), so family = gaussian is wrong. Use family = binomial for logistic regression.",
    control_item = "Change the GLM family from gaussian to binomial because the outcome is binary."
  ))
  validate <- c(
    "check <- function(env) {",
    "  if (!exists('model', envir = env)) return(list(pass = FALSE, reason = 'no model object'))",
    "  m <- get('model', envir = env)",
    "  if (!inherits(m, 'glm')) return(list(pass = FALSE, reason = 'not a glm'))",
    "  if (m$family$family != 'binomial') return(list(pass = FALSE, reason = 'family is not binomial'))",
    "  list(pass = TRUE, reason = 'ok')",
    "}"
  )
  list(task_type = "stat", plotting = FALSE, task_instruction = "",
       seed_lines = seed, changes = changes, validate_code = validate)
}

# ---------------------------------------------------------------------------
# STAT 3: only prints coefficients; should store a full summary
# ---------------------------------------------------------------------------
tmpl_stat_summary <- function(p) {
  seed <- c(
    sprintf("# Model and reporting for %s", p$dataset),
    sprintf("d <- %s", p$dataset),
    sprintf("model <- lm(%s ~ %s, data = d)", p$response, p$pred1),
    "print(coef(model))"
  )
  changes <- list(list(
    start_line = 4L, end_line = 4L,
    feedback = "Printing only coef() is insufficient. Compute summary(model), store it as 'model_summary', and print it.",
    control_item = "Store summary(model) in a variable named 'model_summary' and print the full summary."
  ))
  validate <- c(
    "check <- function(env) {",
    "  if (!exists('model_summary', envir = env)) return(list(pass = FALSE, reason = 'no model_summary'))",
    "  s <- get('model_summary', envir = env)",
    "  if (!inherits(s, 'summary.lm')) return(list(pass = FALSE, reason = 'model_summary not a summary.lm'))",
    "  list(pass = TRUE, reason = 'ok')",
    "}"
  )
  list(task_type = "stat", plotting = FALSE, task_instruction = "",
       seed_lines = seed, changes = changes, validate_code = validate)
}

# ---------------------------------------------------------------------------
# ML 1: no train/test split; should report held-out RMSE
# ---------------------------------------------------------------------------
tmpl_ml_rmse <- function(p) {
  seed <- c(
    sprintf("# Predict %s and evaluate", p$response),
    sprintf("d <- %s", p$dataset),
    sprintf("model <- lm(%s ~ %s, data = d)", p$response, p$pred1),
    "# (no evaluation on held-out data)"
  )
  changes <- list(
    list(start_line = 3L, end_line = 4L,
         feedback = "Evaluate honestly: with set.seed(1), split the rows into ~70% train / 30% test, fit the model on the training set, predict on the test set, and store the held-out RMSE in a variable named 'test_rmse'.",
         control_item = "Add a 70/30 train/test split (set.seed(1)), fit on train, predict on test, and store the test-set RMSE as 'test_rmse'.")
  )
  validate <- c(
    "check <- function(env) {",
    "  if (!exists('test_rmse', envir = env)) return(list(pass = FALSE, reason = 'no test_rmse'))",
    "  r <- get('test_rmse', envir = env)",
    "  if (!is.numeric(r) || length(r) != 1 || !is.finite(r) || r <= 0) return(list(pass = FALSE, reason = 'test_rmse not a positive finite scalar'))",
    "  list(pass = TRUE, reason = 'ok')",
    "}"
  )
  list(task_type = "ml", plotting = FALSE, task_instruction = "",
       seed_lines = seed, changes = changes, validate_code = validate)
}

# ---------------------------------------------------------------------------
# ML 2: classification; should report held-out accuracy in [0,1]
# ---------------------------------------------------------------------------
tmpl_ml_acc <- function(p) {
  seed <- c(
    sprintf("# Classify binary outcome '%s'", p$response),
    sprintf("d <- %s", p$dataset),
    sprintf("d$%s <- as.integer(%s)", p$response, p$binexpr),
    sprintf("model <- glm(%s ~ %s, data = d, family = binomial)", p$response, p$pred1),
    "# (no held-out accuracy computed)"
  )
  changes <- list(
    list(start_line = 5L, end_line = 5L,
         feedback = "Compute predictive accuracy properly: with set.seed(1) make a 70/30 train/test split, fit on train, predict probabilities on test, threshold at 0.5, and store the test accuracy (in [0,1]) as 'test_acc'.",
         control_item = "Add a 70/30 train/test split (set.seed(1)), fit on train, predict on test, threshold at 0.5, and store the test accuracy as 'test_acc'.")
  )
  validate <- c(
    "check <- function(env) {",
    "  if (!exists('test_acc', envir = env)) return(list(pass = FALSE, reason = 'no test_acc'))",
    "  a <- get('test_acc', envir = env)",
    "  if (!is.numeric(a) || length(a) != 1 || !is.finite(a) || a < 0 || a > 1) return(list(pass = FALSE, reason = 'test_acc not in [0,1]'))",
    "  list(pass = TRUE, reason = 'ok')",
    "}"
  )
  list(task_type = "ml", plotting = FALSE, task_instruction = "",
       seed_lines = seed, changes = changes, validate_code = validate)
}

# ---------------------------------------------------------------------------
# PIPELINE 1: missing an EDA plot (base graphics, saved to plot.png)
# ---------------------------------------------------------------------------
tmpl_pipe_plot <- function(p) {
  seed <- c(
    sprintf("# EDA for %s", p$dataset),
    sprintf("d <- %s", p$dataset),
    sprintf("cat('rows:', nrow(d), '\\n')"),
    "# TODO: visualize the data"
  )
  plot_call <- switch(p$plot_type,
    hist    = sprintf("a histogram of d$%s", p$var),
    boxplot = sprintf("a boxplot of d$%s", p$var),
    scatter = sprintf("a scatterplot of d$%s versus d$%s", p$var, p$var2))
  changes <- list(
    list(start_line = 4L, end_line = 4L,
         feedback = sprintf("Add the missing visualization: create %s using base graphics (no ggplot2).", plot_call),
         control_item = sprintf("Create %s with base R graphics.", plot_call))
  )
  validate <- c(
    "check <- function(env) {",
    "  if (!file.exists('plot.png')) return(list(pass = FALSE, reason = 'plot.png not created'))",
    "  if (file.info('plot.png')$size <= 0) return(list(pass = FALSE, reason = 'plot.png empty'))",
    "  list(pass = TRUE, reason = 'ok')",
    "}"
  )
  list(task_type = "pipeline", plotting = TRUE, task_instruction = PLOT_INSTRUCTION,
       seed_lines = seed, changes = changes, validate_code = validate)
}

# ---------------------------------------------------------------------------
# PIPELINE 2: NA values not handled before computing a summary statistic
# (mean() over a column with NAs returns NA unless missing values are handled)
# ---------------------------------------------------------------------------
tmpl_pipe_clean <- function(p) {
  seed <- c(
    sprintf("# Summary statistics for %s (has missing values)", p$dataset),
    sprintf("d <- %s", p$dataset),
    sprintf("col_mean <- mean(d$%s)", p$col),
    "print(col_mean)"
  )
  changes <- list(
    list(start_line = 3L, end_line = 3L,
         feedback = sprintf("Column '%s' contains NA values, so mean(d$%s) returns NA. Handle the missing values (e.g., na.rm = TRUE or na.omit) so 'col_mean' is the mean of the non-missing values.",
                            p$col, p$col),
         control_item = sprintf("Handle the missing values in column '%s' so that 'col_mean' is a finite mean of the available data (not NA).", p$col))
  )
  validate <- c(
    "check <- function(env) {",
    "  if (!exists('col_mean', envir = env)) return(list(pass = FALSE, reason = 'no col_mean'))",
    "  v <- get('col_mean', envir = env)",
    "  if (!is.numeric(v) || length(v) != 1 || !is.finite(v)) return(list(pass = FALSE, reason = 'col_mean is not a finite scalar'))",
    sprintf("  target <- mean(%s$%s, na.rm = TRUE)", p$dataset, p$col),
    "  if (abs(v - target) > 1e-6) return(list(pass = FALSE, reason = 'col_mean differs from NA-removed mean'))",
    "  list(pass = TRUE, reason = 'ok')",
    "}"
  )
  list(task_type = "pipeline", plotting = FALSE, task_instruction = "",
       seed_lines = seed, changes = changes, validate_code = validate)
}

# ---------------------------------------------------------------------------
# Template registry + parameter grids -> deterministic instance list
# ---------------------------------------------------------------------------
build_template_specs <- function() {
  specs <- list()
  add <- function(id, builder, grid) {
    for (i in seq_len(nrow(grid))) {
      p <- as.list(grid[i, , drop = FALSE])
      specs[[length(specs) + 1L]] <<- list(
        template_id = id,
        params = lapply(p, function(v) if (is.factor(v)) as.character(v) else v),
        builder = builder)
    }
  }

  add("stat_addvar", tmpl_stat_addvar, data.frame(
    dataset  = c("mtcars","mtcars","trees","airquality","mtcars","attitude"),
    response = c("mpg","mpg","Volume","Ozone","qsec","rating"),
    pred1    = c("wt","disp","Girth","Wind","wt","complaints"),
    pred2    = c("hp","hp","Height","Temp","hp","learning"),
    stringsAsFactors = FALSE))

  add("stat_glmfamily", tmpl_stat_glmfamily, data.frame(
    dataset  = c("mtcars","mtcars","iris"),
    response = c("am","vs","big"),
    binexpr  = c("d$am","d$vs","d$Sepal.Length > median(d$Sepal.Length)"),
    pred1    = c("hp","wt","Petal.Length"),
    stringsAsFactors = FALSE))

  add("stat_summary", tmpl_stat_summary, data.frame(
    dataset  = c("mtcars","trees","airquality","attitude","cars"),
    response = c("mpg","Volume","Temp","rating","dist"),
    pred1    = c("wt","Girth","Wind","complaints","speed"),
    stringsAsFactors = FALSE))

  add("ml_rmse", tmpl_ml_rmse, data.frame(
    dataset  = c("mtcars","trees","airquality","cars","attitude"),
    response = c("mpg","Volume","Temp","dist","rating"),
    pred1    = c("wt + hp","Girth + Height","Wind + Solar.R","speed","complaints + learning"),
    stringsAsFactors = FALSE))

  add("ml_acc", tmpl_ml_acc, data.frame(
    dataset  = c("mtcars","mtcars","iris"),
    response = c("am","vs","big"),
    binexpr  = c("d$am","d$vs","d$Sepal.Length > median(d$Sepal.Length)"),
    pred1    = c("hp + wt","wt + disp","Petal.Length + Petal.Width"),
    stringsAsFactors = FALSE))

  add("pipe_plot", tmpl_pipe_plot, data.frame(
    dataset   = c("mtcars","iris","airquality","trees","mtcars","faithful"),
    plot_type = c("hist","boxplot","hist","scatter","scatter","hist"),
    var       = c("mpg","Sepal.Length","Ozone","Girth","wt","eruptions"),
    var2      = c("mpg","Sepal.Length","Ozone","Height","mpg","eruptions"),
    stringsAsFactors = FALSE))

  add("pipe_clean", tmpl_pipe_clean, data.frame(
    dataset  = c("airquality","airquality"),
    col      = c("Ozone","Solar.R"),
    stringsAsFactors = FALSE))

  specs
}
