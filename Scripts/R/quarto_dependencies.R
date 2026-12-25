quarto_dependencies <- function() {
  pkgs <- c(
    "tidyverse",
    "rlang",
    "glue",
    "fixest",
    "labelled",
    "broom",
    "gt",
    "knitr",
    "kableExtra",
    "openintro"
  )

  pkgs_load <- FALSE

  # CLI:
  cli::cli_h1("Quarto dependencies")
  cli::cli_text("This functions sets the quarto environment when working in R")
  cli::cli_rule()

  if (!pkgs_load) {
    pacman::p_load(char = pkgs)
    cli::cli_alert_success("packages loaded:")
    cli::cli_ul()
    for (p in pkgs) {
      cli::cli_li("{.pkg {p}}")
    }
    pkgs_load <- TRUE
  }
}
quarto_dependencies()
