# apply_patch.R — splice model-returned named functions into a seed script.
#
# For large tiers (T4-T6) the model returns ONLY the corrected top-level
# function definitions. We parse them, then replace the matching functions in
# the seed by name (preserving the seed's driver and untouched functions), and
# return the spliced script. Base R only (parse + srcref); no packages.

# Is a parsed top-level expression a `name <- function(...) {...}` assignment?
.is_fun_assign <- function(e) {
  is.call(e) && length(e) == 3 &&
    as.character(e[[1]]) %in% c("<-", "=", "<<-") &&
    is.call(e[[3]]) && identical(e[[3]][[1]], as.name("function"))
}
.fun_name <- function(e) as.character(e[[2]])

# Parse R code, tolerating truncation: if the full text fails to parse (e.g. the
# model's output was cut off mid-definition), drop trailing lines until the
# remaining prefix parses, salvaging the complete definitions emitted before the cut.
.parse_tolerant <- function(code_text) {
  exprs <- tryCatch(parse(text = code_text, keep.source = TRUE), error = function(e) NULL)
  if (!is.null(exprs)) return(exprs)
  lines <- strsplit(code_text, "\n", fixed = TRUE)[[1]]
  hi <- length(lines)
  while (hi > 3) {
    hi <- hi - 1L
    exprs <- tryCatch(parse(text = paste(lines[1:hi], collapse = "\n"), keep.source = TRUE),
                      error = function(e) NULL)
    if (!is.null(exprs)) return(exprs)
  }
  NULL
}

# Extract named function definitions (name -> source text) from R code text.
extract_functions <- function(code_text) {
  exprs <- .parse_tolerant(code_text)
  if (is.null(exprs)) return(NULL)
  out <- list()
  for (k in seq_along(exprs)) {
    e <- exprs[[k]]
    if (.is_fun_assign(e)) {
      nm <- .fun_name(e)
      out[[nm]] <- paste(deparse(e), collapse = "\n")
    }
  }
  out
}

# ---- edit-block contract (aider-style SEARCH/REPLACE) ----------------------
# See docs/EDITBLOCK_VALIDATION.md for the authoritative spec.
# Parse blocks of the form:
#   <<<<<<< SEARCH\n...\n=======\n...\n>>>>>>> REPLACE
# and apply them to seed_lines by exact, unique fixed-string match.
# Returns list(ok, lines, n_applied, n_blocks, reason).
apply_editblocks <- function(seed_lines, patch_code_text) {
  lines <- strsplit(patch_code_text, "\n", fixed = TRUE)[[1]]
  is_f <- function(l, tag) grepl(paste0("^\\s*", tag), l)
  blocks <- list(); i <- 1L; n <- length(lines)
  while (i <= n) {
    if (is_f(lines[i], "<{7}\\s*SEARCH")) {
      j <- i + 1L; search <- character(0)
      while (j <= n && !is_f(lines[j], "={7}")) { search <- c(search, lines[j]); j <- j + 1L }
      if (j > n) break
      k <- j + 1L; repl <- character(0)
      while (k <= n && !is_f(lines[k], ">{7}\\s*REPLACE")) { repl <- c(repl, lines[k]); k <- k + 1L }
      if (k > n) break
      blocks[[length(blocks) + 1L]] <- list(search = search, replace = repl)
      i <- k + 1L
    } else i <- i + 1L
  }
  if (length(blocks) == 0L)
    return(list(ok = FALSE, n_applied = 0L, n_blocks = 0L,
                reason = "no parseable SEARCH/REPLACE blocks"))

  text <- paste(seed_lines, collapse = "\n")
  applied <- 0L; fails <- character(0)
  for (b in seq_along(blocks)) {
    st <- paste(blocks[[b]]$search, collapse = "\n")
    if (!nzchar(trimws(st))) { fails <- c(fails, sprintf("block %d: empty search", b)); next }
    hits <- gregexpr(st, text, fixed = TRUE)[[1]]
    nhit <- if (identical(as.integer(hits[1]), -1L)) 0L else length(hits)
    if (nhit == 0L) { fails <- c(fails, sprintf("block %d: no match", b)); next }
    if (nhit > 1L)  { fails <- c(fails, sprintf("block %d: ambiguous (%d matches)", b, nhit)); next }
    rt <- paste(blocks[[b]]$replace, collapse = "\n")
    pre  <- substr(text, 1L, hits[1] - 1L)
    post <- substr(text, hits[1] + attr(hits, "match.length")[1], nchar(text))
    text <- paste0(pre, rt, post)
    applied <- applied + 1L
  }
  if (applied == 0L)
    return(list(ok = FALSE, n_applied = 0L, n_blocks = length(blocks),
                reason = paste("no block applied:", paste(fails, collapse = "; "))))
  list(ok = TRUE, lines = strsplit(text, "\n", fixed = TRUE)[[1]],
       n_applied = applied, n_blocks = length(blocks),
       reason = if (length(fails)) paste("partial:", paste(fails, collapse = "; ")) else "ok")
}

# Splice corrected functions (from model output) into the seed.
# Returns list(ok, lines, n_replaced, reason).
apply_patch <- function(seed_lines, patch_code_text) {
  patch_funs <- extract_functions(patch_code_text)
  if (is.null(patch_funs)) return(list(ok = FALSE, reason = "patch did not parse"))
  if (length(patch_funs) == 0L) return(list(ok = FALSE, reason = "patch contained no function definitions"))

  seed_text <- paste(seed_lines, collapse = "\n")
  seed_exprs <- tryCatch(parse(text = seed_text, keep.source = TRUE), error = function(e) NULL)
  if (is.null(seed_exprs)) return(list(ok = FALSE, reason = "seed did not parse"))
  srcrefs <- attr(seed_exprs, "srcref")

  # collect line spans of seed's named functions that the patch overrides
  repl <- list()
  for (k in seq_along(seed_exprs)) {
    e <- seed_exprs[[k]]
    if (.is_fun_assign(e)) {
      nm <- .fun_name(e)
      if (!is.null(patch_funs[[nm]])) {
        sr <- srcrefs[[k]]
        repl[[length(repl) + 1L]] <- list(start = sr[1], end = sr[3],
                                          text = patch_funs[[nm]], name = nm)
      }
    }
  }
  if (length(repl) == 0L)
    return(list(ok = FALSE, reason = "no patched function matched a seed function"))

  # splice from the bottom up so earlier line indices stay valid
  repl <- repl[order(vapply(repl, function(r) r$start, numeric(1)), decreasing = TRUE)]
  lines <- seed_lines
  for (r in repl) {
    new_block <- strsplit(r$text, "\n", fixed = TRUE)[[1]]
    lines <- c(if (r$start > 1) lines[1:(r$start - 1)] else character(0),
               new_block,
               if (r$end < length(lines)) lines[(r$end + 1):length(lines)] else character(0))
  }
  list(ok = TRUE, lines = lines, n_replaced = length(repl), reason = "ok")
}
