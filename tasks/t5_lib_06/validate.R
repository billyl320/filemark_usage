check <- function(env) {
  g  <- function(nm) get(nm, envir = env)
  ex <- function(nm) exists(nm, envir = env)
  .cks <- list()
  .add <- function(ok, reason) .cks[[length(.cks) + 1L]] <<- list(ok = isTRUE(ok), reason = reason)
  dd <- get('d', envir = env)
  e_res_1 <- local({ m <- lm(y ~ x1 + x2, data = dd); sqrt(mean((dd$y - predict(m))^2)) })
  e_res_20 <- sum(dd$x1 > 1)
  e_res_28 <- tapply(dd$y, dd$g, mean)
  e_res_37 <- mean(dd$x3, na.rm = TRUE)
  .add(tryCatch(ex('res_1') && is.finite(g('res_1')$rmse) && abs(g('res_1')$rmse - e_res_1) < 1e-6, error = function(e) FALSE), "block 1 (analyze_block_1) incorrect")
  .add(tryCatch(ex('res_20') && g('res_20')$cnt == e_res_20, error = function(e) FALSE), "block 20 (analyze_block_20) incorrect")
  .add(tryCatch(ex('res_28') && length(g('res_28')$gm) == length(e_res_28) && max(abs(as.numeric(g('res_28')$gm) - as.numeric(e_res_28))) < 1e-6, error = function(e) FALSE), "block 28 (analyze_block_28) incorrect")
  .add(tryCatch(ex('res_37') && is.finite(g('res_37')$mu) && abs(g('res_37')$mu - e_res_37) < 1e-6, error = function(e) FALSE), "block 37 (analyze_block_37) incorrect")
  .ok <- vapply(.cks, function(x) x$ok, logical(1))
  .fails <- vapply(.cks[!.ok], function(x) x$reason, character(1))
  list(pass = all(.ok), n_pass = sum(.ok), n_total = length(.ok),
       reason = if (all(.ok)) 'ok' else paste(.fails, collapse = '; '))
}
