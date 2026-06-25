# json_min.R — a small, dependency-free JSON reader/writer in base R.
#
# Scope: enough JSON to (a) read/write our own changes.json / meta.json, and
# (b) parse the fields we need out of Ollama / Claude API responses.
# Supports objects, arrays, strings (with standard escapes), numbers,
# true/false/null. Returns R lists (objects -> named list, arrays -> unnamed
# list). This keeps the whole pipeline package-free.

# ---- parser -----------------------------------------------------------------

json_parse <- function(txt) {
  txt <- paste(txt, collapse = "\n")
  chars <- strsplit(txt, "", fixed = TRUE)[[1]]
  n <- length(chars)
  pos <- 1L

  peek <- function() if (pos <= n) chars[pos] else ""
  skip_ws <- function() {
    while (pos <= n && chars[pos] %in% c(" ", "\t", "\n", "\r")) pos <<- pos + 1L
  }

  parse_value <- function() {
    skip_ws()
    ch <- peek()
    if (ch == "{") return(parse_object())
    if (ch == "[") return(parse_array())
    if (ch == "\"") return(parse_string())
    if (ch == "-" || (ch >= "0" && ch <= "9")) return(parse_number())
    if (ch == "t" || ch == "f") return(parse_bool())
    if (ch == "n") return(parse_null())
    stop(sprintf("json_parse: unexpected character '%s' at position %d", ch, pos))
  }

  parse_string <- function() {
    pos <<- pos + 1L  # opening quote
    out <- character(0)
    while (pos <= n) {
      ch <- chars[pos]
      if (ch == "\"") { pos <<- pos + 1L; break }
      if (ch == "\\") {
        pos <<- pos + 1L
        esc <- chars[pos]
        out <- c(out, switch(esc,
          "n" = "\n", "t" = "\t", "r" = "\r", "b" = "\b", "f" = "\f",
          "\"" = "\"", "\\" = "\\", "/" = "/",
          "u" = {
            hex <- paste(chars[(pos + 1L):(pos + 4L)], collapse = "")
            pos <<- pos + 4L
            intToUtf8(strtoi(hex, base = 16L))
          },
          esc))
        pos <<- pos + 1L
      } else {
        out <- c(out, ch); pos <<- pos + 1L
      }
    }
    paste(out, collapse = "")
  }

  parse_number <- function() {
    start <- pos
    while (pos <= n && (chars[pos] %in% c("-", "+", ".", "e", "E") ||
                        (chars[pos] >= "0" && chars[pos] <= "9"))) {
      pos <<- pos + 1L
    }
    as.numeric(paste(chars[start:(pos - 1L)], collapse = ""))
  }

  parse_bool <- function() {
    if (paste(chars[pos:(pos + 3L)], collapse = "") == "true") {
      pos <<- pos + 4L; return(TRUE)
    }
    pos <<- pos + 5L; FALSE  # "false"
  }

  parse_null <- function() { pos <<- pos + 4L; NULL }

  parse_array <- function() {
    pos <<- pos + 1L  # [
    res <- list()
    skip_ws()
    if (peek() == "]") { pos <<- pos + 1L; return(res) }
    repeat {
      res[[length(res) + 1L]] <- parse_value()
      skip_ws()
      ch <- peek()
      if (ch == ",") { pos <<- pos + 1L; next }
      if (ch == "]") { pos <<- pos + 1L; break }
      stop("json_parse: malformed array")
    }
    res
  }

  parse_object <- function() {
    pos <<- pos + 1L  # {
    res <- list()
    skip_ws()
    if (peek() == "}") { pos <<- pos + 1L; return(res) }
    repeat {
      skip_ws()
      key <- parse_string()
      skip_ws()
      stopifnot(peek() == ":"); pos <<- pos + 1L
      res[[key]] <- parse_value()
      skip_ws()
      ch <- peek()
      if (ch == ",") { pos <<- pos + 1L; next }
      if (ch == "}") { pos <<- pos + 1L; break }
      stop("json_parse: malformed object")
    }
    res
  }

  val <- parse_value()
  val
}

json_read_file <- function(path) json_parse(readLines(path, warn = FALSE, encoding = "UTF-8"))

# ---- writer -----------------------------------------------------------------

.json_escape <- function(s) {
  s <- gsub("\\\\", "\\\\\\\\", s)
  s <- gsub("\"", "\\\\\"", s)
  s <- gsub("\n", "\\\\n", s)
  s <- gsub("\t", "\\\\t", s)
  s <- gsub("\r", "\\\\r", s)
  s
}

json_write_value <- function(x, indent = 0L) {
  pad  <- strrep("  ", indent)
  pad1 <- strrep("  ", indent + 1L)
  if (is.null(x)) return("null")
  if (is.logical(x) && length(x) == 1L) return(if (x) "true" else "false")
  if (is.numeric(x) && length(x) == 1L) {
    if (x == round(x) && is.finite(x)) return(format(x, scientific = FALSE, trim = TRUE))
    return(format(x, trim = TRUE))
  }
  if (is.character(x) && length(x) == 1L && is.null(names(x))) {
    return(paste0("\"", .json_escape(x), "\""))
  }
  # named list / vector -> object
  if (!is.null(names(x)) && length(names(x)) == length(x)) {
    items <- vapply(seq_along(x), function(i) {
      paste0(pad1, "\"", .json_escape(names(x)[i]), "\": ",
             json_write_value(x[[i]], indent + 1L))
    }, character(1))
    return(paste0("{\n", paste(items, collapse = ",\n"), "\n", pad, "}"))
  }
  # unnamed list / vector -> array
  if (length(x) == 0L) return("[]")
  items <- vapply(seq_along(x), function(i) {
    paste0(pad1, json_write_value(x[[i]], indent + 1L))
  }, character(1))
  paste0("[\n", paste(items, collapse = ",\n"), "\n", pad, "]")
}

json_write_file <- function(x, path) {
  writeLines(json_write_value(x), path, useBytes = TRUE)
  invisible(path)
}
