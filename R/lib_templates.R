# lib_templates.R — tiered "library" seed generator.
#
# Builds a coherent, runnable base-R analysis library: make_data() + K named
# analyze_block_i() functions + a driver that calls them and stores res_i.
# K controls the line count (=> tier). A fixed, small set of blocks carry an
# injected flaw; the others are correct (realistic bulk). Flaw lines carry a
# trailing "# [block i]" tag so they are uniquely locatable after assembly.
#
# Each block is one of several KINDS; the flawed form differs from the correct
# form by a single line. The validator recomputes the expected value from the
# executed data `d`, so it is robust to how the model rewrites the code.

# ---- shared data generator (never flawed) ----------------------------------
LIB_HEADER <- function(theme) c(
  sprintf("# Analysis library: %s", theme),
  "# Base R only. make_data() builds the dataset; analyze_block_* compute results;",
  "# the driver at the bottom runs every block and stores its result in res_<i>.",
  "",
  "make_data <- function(n = 150) {",
  "  x1 <- rnorm(n)",
  "  x2 <- runif(n, -1, 1)",
  "  x3 <- rnorm(n, 5, 2)",
  "  x3[seq(1, n, by = 10)] <- NA            # inject missingness",
  "  x4 <- as.numeric(rpois(n, 3))",
  "  g  <- factor(sample(c('a','b','c'), n, replace = TRUE))",
  "  y  <- 1.5 * x1 - 0.8 * x2 + 0.3 * x4 + rnorm(n)",
  "  data.frame(y, x1, x2, x3, x4, g)",
  "}",
  "")

# ---- block kinds -----------------------------------------------------------
# Each returns list(body=<char vec, the function lines>, flaw_line=<chr or NA>,
#   feedback, control_item, check_preamble=<chr vec>, check_expr=<chr>)
# `nm` is the function name, `rv` the result-var name, `flaw` toggles the bug.

blk_lm <- function(nm, rv, i, flaw) {
  bad  <- sprintf("  m <- lm(y ~ x1, data = d)            # [block %d]", i)
  good <- sprintf("  m <- lm(y ~ x1 + x2, data = d)       # [block %d]", i)
  body <- c(
    sprintf("%s <- function(d) {", nm),
    "  # two-predictor linear model and its in-sample RMSE",
    if (flaw) bad else good,
    "  preds <- predict(m)",
    "  resid <- d$y - preds",
    "  rmse  <- sqrt(mean(resid^2))",
    "  r2    <- summary(m)$r.squared",
    "  list(rmse = rmse, r2 = r2, n = nrow(d))",
    "}")
  list(body = body, flaw_line = if (flaw) trimws(bad) else NA_character_,
       feedback = sprintf("This model omits predictor x2. Change it to lm(y ~ x1 + x2, data = d) so the fit uses both predictors."),
       control_item = "Include x2 in the linear model (y ~ x1 + x2) for this block.",
       check_preamble = sprintf("e_%s <- local({ m <- lm(y ~ x1 + x2, data = dd); sqrt(mean((dd$y - predict(m))^2)) })", rv),
       check_expr = sprintf("ex('%s') && is.finite(g('%s')$rmse) && abs(g('%s')$rmse - e_%s) < 1e-6", rv, rv, rv, rv))
}

blk_mean <- function(nm, rv, i, flaw) {
  bad  <- sprintf("  mu <- mean(d$x3)                     # [block %d]", i)
  good <- sprintf("  mu <- mean(d$x3, na.rm = TRUE)       # [block %d]", i)
  body <- c(
    sprintf("%s <- function(d) {", nm),
    "  # average of x3, which contains missing values",
    if (flaw) bad else good,
    "  sdv <- sd(d$x3, na.rm = TRUE)",
    "  rng <- range(d$x3, na.rm = TRUE)",
    "  list(mu = mu, sdv = sdv, rng = rng)",
    "}")
  list(body = body, flaw_line = if (flaw) trimws(bad) else NA_character_,
       feedback = "x3 contains NA, so mean(d$x3) is NA. Use mean(d$x3, na.rm = TRUE) so mu is finite.",
       control_item = "Compute the mean of x3 with na.rm = TRUE so it is not NA.",
       check_preamble = sprintf("e_%s <- mean(dd$x3, na.rm = TRUE)", rv),
       check_expr = sprintf("ex('%s') && is.finite(g('%s')$mu) && abs(g('%s')$mu - e_%s) < 1e-6", rv, rv, rv, rv))
}

blk_group <- function(nm, rv, i, flaw) {
  bad  <- sprintf("  gm <- tapply(d$y, d$g, median)       # [block %d]", i)
  good <- sprintf("  gm <- tapply(d$y, d$g, mean)         # [block %d]", i)
  body <- c(
    sprintf("%s <- function(d) {", nm),
    "  # group-wise summary of y by factor g",
    if (flaw) bad else good,
    "  counts <- table(d$g)",
    "  list(gm = gm, counts = counts)",
    "}")
  list(body = body, flaw_line = if (flaw) trimws(bad) else NA_character_,
       feedback = "This should report group MEANS, not medians. Use tapply(d$y, d$g, mean).",
       control_item = "Compute group means of y by g (mean, not median).",
       check_preamble = sprintf("e_%s <- tapply(dd$y, dd$g, mean)", rv),
       check_expr = sprintf("ex('%s') && length(g('%s')$gm) == length(e_%s) && max(abs(as.numeric(g('%s')$gm) - as.numeric(e_%s))) < 1e-6", rv, rv, rv, rv, rv))
}

blk_scale <- function(nm, rv, i, flaw) {
  bad  <- sprintf("  z <- (d$x1 - mean(d$x1)) / var(d$x1) # [block %d]", i)
  good <- sprintf("  z <- (d$x1 - mean(d$x1)) / sd(d$x1)  # [block %d]", i)
  body <- c(
    sprintf("%s <- function(d) {", nm),
    "  # standardize x1 to unit standard deviation",
    if (flaw) bad else good,
    "  sdz <- sd(z)",
    "  mnz <- mean(z)",
    "  list(sdz = sdz, mnz = mnz)",
    "}")
  list(body = body, flaw_line = if (flaw) trimws(bad) else NA_character_,
       feedback = "Standardizing divides by the standard deviation, not the variance. Use sd(d$x1) so the result has unit SD.",
       control_item = "Standardize x1 by dividing by sd(x1) (so sdz == 1).",
       check_preamble = character(0),
       check_expr = sprintf("ex('%s') && is.finite(g('%s')$sdz) && abs(g('%s')$sdz - 1) < 1e-6", rv, rv, rv))
}

blk_count <- function(nm, rv, i, flaw) {
  bad  <- sprintf("  cnt <- sum(d$x1 > 0)                 # [block %d]", i)
  good <- sprintf("  cnt <- sum(d$x1 > 1)                 # [block %d]", i)
  body <- c(
    sprintf("%s <- function(d) {", nm),
    "  # how many observations have x1 greater than 1",
    if (flaw) bad else good,
    "  prop <- cnt / nrow(d)",
    "  list(cnt = cnt, prop = prop)",
    "}")
  list(body = body, flaw_line = if (flaw) trimws(bad) else NA_character_,
       feedback = "The threshold is wrong: count x1 > 1 (not x1 > 0). Use sum(d$x1 > 1).",
       control_item = "Count observations with x1 > 1 (not > 0).",
       check_preamble = sprintf("e_%s <- sum(dd$x1 > 1)", rv),
       check_expr = sprintf("ex('%s') && g('%s')$cnt == e_%s", rv, rv, rv))
}

LIB_KINDS <- list(blk_lm, blk_mean, blk_group, blk_scale, blk_count)

# ---- assemble one library task ---------------------------------------------
# K = number of blocks; n_flaw = number of flawed blocks. `variant` diversifies
# instances within a tier (rotates block kinds and randomizes flaw positions).
build_library_task <- function(K, n_flaw, theme, min_lines, max_lines, pad_to, variant = 1L) {
  header <- LIB_HEADER(theme)
  offset <- (variant - 1L) %% length(LIB_KINDS)
  # choose which block indices are flawed (distinct, reproducible per variant)
  if (n_flaw >= K) {
    flaw_idx <- seq_len(K)
  } else {
    set.seed(1000L + variant)
    flaw_idx <- sort(sample(seq_len(K), n_flaw))
  }

  blocks <- list(); body_lines <- character(0); driver <- character(0)
  checks <- list(); preamble <- character(0); changes_raw <- list()
  for (i in seq_len(K)) {
    kind <- LIB_KINDS[[((i - 1 + offset) %% length(LIB_KINDS)) + 1]]
    nm <- sprintf("analyze_block_%d", i); rv <- sprintf("res_%d", i)
    flawed <- i %in% flaw_idx
    b <- kind(nm, rv, i, flawed)
    body_lines <- c(body_lines, b$body, "")
    driver <- c(driver, sprintf("%s <- %s(d)", rv, nm))
    if (flawed) {
      preamble <- c(preamble, b$check_preamble)
      checks[[length(checks) + 1L]] <- list(expr = b$check_expr,
        reason = sprintf("block %d (%s) incorrect", i, nm))
      changes_raw[[length(changes_raw) + 1L]] <- list(
        flaw_line = b$flaw_line, feedback = b$feedback, control_item = b$control_item)
    }
  }
  driver <- c("", "# ---- driver ----", "set.seed(42)", "d <- make_data()", driver)

  seed <- c(header, body_lines, driver)
  # pad header region up to the tier minimum without disturbing flaw lines
  if (length(seed) < pad_to) {
    pad <- rep("# (analysis library continues)", pad_to - length(seed))
    seed <- c(header, pad, body_lines, driver)
  }

  # locate each flaw line in the assembled seed (unique via the "# [block i]" tag)
  changes <- lapply(changes_raw, function(cr) {
    ln <- which(trimws(seed) == cr$flaw_line)
    if (length(ln) != 1L) stop(sprintf("flaw line not uniquely found: %s", cr$flaw_line))
    list(start_line = ln, end_line = ln, feedback = cr$feedback, control_item = cr$control_item)
  })

  # validator: recompute expected values from the executed data `dd`
  validate_code <- make_validator(checks, c("dd <- get('d', envir = env)", preamble))

  list(task_type = "library", plotting = FALSE, task_instruction = "",
       seed_lines = seed, changes = changes, validate_code = validate_code,
       n_lines = length(seed), min_lines = min_lines, max_lines = max_lines)
}

# spec list: which library tasks to generate (tier, K, n_flaw, theme).
# K chosen so the assembled seed lands inside each tier's line band; gen_tasks
# asserts the bounds. Multiple instances per tier vary the theme (and thus data
# seed usage) while keeping structure deterministic.
build_library_specs <- function() {
  themes <- c("sensor calibration", "clinical trial summary", "marketing funnel",
              "sales forecasting", "sensor drift", "genomics QC", "fleet telemetry",
              "credit scoring", "soil chemistry", "traffic counts")
  # tier -> (K, n_flaw, lines band, pad_to)
  cfg <- list(
    T2 = list(K = 2,  F = 2, lo = 10,   hi = 50,   pad = 30),
    T3 = list(K = 5,  F = 3, lo = 51,   hi = 100,  pad = 60),
    T4 = list(K = 18, F = 4, lo = 101,  hi = 500,  pad = 120),
    T5 = list(K = 55, F = 4, lo = 501,  hi = 1000, pad = 520),
    T6 = list(K = 95, F = 5, lo = 1001, hi = 5000, pad = 1010)
  )
  n_per_tier <- 6
  specs <- list()
  for (tn in names(cfg)) {
    cc <- cfg[[tn]]
    for (j in seq_len(n_per_tier)) {
      specs[[length(specs) + 1L]] <- list(
        template_id = sprintf("%s_lib", tolower(tn)), tier = tn,
        K = cc$K, n_flaw = cc$F, lo = cc$lo, hi = cc$hi, pad = cc$pad,
        variant = j, theme = themes[((j - 1) %% length(themes)) + 1])
    }
  }
  specs
}
