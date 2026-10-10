# config.R — experiment configuration (single source of truth for the run).

# The 7 models under study.
#   provider: "ollama" (local HTTP API) or "claude" (claude CLI)
#   call_id : model name passed to the provider
MODELS <- list(
  list(name = "qwen2.5-coder:14b", provider = "ollama", call_id = "qwen2.5-coder:14b"),
  list(name = "qwen3-coder:30b",   provider = "ollama", call_id = "qwen3-coder:30b"),
  list(name = "llama3.1:latest",   provider = "ollama", call_id = "llama3.1:latest"),
  list(name = "gemma3:27b",        provider = "ollama", call_id = "gemma3:27b"),
  list(name = "gemma4:26b",        provider = "ollama", call_id = "gemma4:26b"),
  list(name = "claude-sonnet",     provider = "claude", call_id = "claude-sonnet-5"),   # pinned (R1): the ID the July runs resolved to
  list(name = "claude-opus",       provider = "claude", call_id = "claude-opus-4-8")    # pinned (R1): the ID the July runs resolved to
)

ARMS <- c("control", "treatment")

# Seed-size tiers (lines of code). Ordered factor used throughout analysis.
TIER_LEVELS <- c("T1", "T2", "T3", "T4", "T5", "T6")
TIER_BOUNDS <- list(T1 = c(1, 9), T2 = c(10, 50), T3 = c(51, 100),
                    T4 = c(101, 500), T5 = c(501, 1000), T6 = c(1001, Inf))
# Output contract: scripts < this many lines => full rewrite; else function-patch.
PATCH_LINE_THRESHOLD <- 100
output_mode_for <- function(n_lines) if (n_lines < PATCH_LINE_THRESHOLD) "full" else "patch"

# Ollama's default local endpoint: loopback address + default port + public API
# path, straight from the Ollama docs — contains no machine-identifying info.
OLLAMA_URL       <- "http://127.0.0.1:11434/api/generate"
OLLAMA_TEMP      <- 0.4
OLLAMA_NUM_PREDICT <- 8192  # cap generation length (bounds time; ample for patches/rewrites)
# Context window sent to Ollama as num_ctx. NA = not sent, so Ollama uses its default
# (4,096 tokens in 0.20.4): that is how the original runs were made, and it truncated
# every T5/T6 prompt. The revision re-run sets it with --num-ctx 32768
# (docs/REVISION_R1.md); leaving it NA keeps the original request byte-identical.
OLLAMA_NUM_CTX   <- NA
GEN_TIMEOUT_S    <- 600    # per model call (large-tier prefills on big local models are slow)
CLAUDE_TIMEOUT_S <- 300    # hard timeout for a single claude CLI call (prevents hangs)
VALIDATE_TIMEOUT_S <- 30   # per candidate execution

RESULTS_CSV  <- "results/results.csv"
RUNS_DIR     <- "results/runs"

# CSV schema (one row per run)
RESULT_COLS <- c("run_id", "timestamp", "model", "provider", "arm", "task_id", "template_id",
                 "task_type", "tier", "output_mode", "rep", "run_status", "reason",
                 "n_pass", "n_total", "score", "constraint_ok", "constraint_reason",
                 "out_tokens", "prompt_tokens", "total_tokens", "time_sec", "call_ok")
