#' @title dependencies.R
#' @name dependencies
#' @author Adam Malmén
#' @description
#' Simple script to be sourced by every stand alone script for each chapter.
#' Contains one function that set up the environment.
#' This script proceed to install the dependencies of the repository to
#' execute the results.
#' @details
#' Utilizes pacman and cli. These must be installed and loaded for the function to run.

install <- c("pacman", "cli")
# install.packages(pkgs = install)
pacman::p_load(char = install)

dependencies <- function() {
  libs <- c(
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
  load_pkgs <- FALSE

  theme <- FALSE

  cli::cli_h1("Dependencies")
  cli::cli_text(
    "Set-up process loads {length(libs)} package{?s} into the environment:"
  )
  cli::cli_ul()
  for (p in libs) {
    cli::cli_li("{.pkg {p}}")
  }
  cli::cli_end()
  cli::cli_text("Theme will then be set to {.fn theme_classic} \n")

  # load packages:
  if (!load_pkgs) {
    ans_1 <- utils::menu(title = "Load libraries?", choices = c("Yes", "No"))
    if (ans_1 == 1) {
      pacman::p_load(char = libs)
      load_pkgs <- TRUE
      cli::cli_alert_success("Loaded {length(libs)} package{?s}: {.pkg {libs}}")
    } else {
      cli::cli_abort(c(
        "Aborted.",
        "x" = "{.pkg {libs}} must be loaded."
      ))
    }
  }

  if (!theme) {
    ans_2 <- utils::menu(
      title = "Set theme to theme_classic?",
      choices = c("Yes", "No")
    )
    if (ans_2 == 1) {
      theme_set(theme_classic())
      theme <- TRUE
      cli::cli_alert_success("Theme set to {.fn theme_classic}")
    } else {
      cli::cli_abort(c(
        "Aborted.",
        "x" = "Theme should be set to {.fn theme_classic}."
      ))
    }
  }

  if (load_pkgs && theme) {
    cli::cli_rule()
    cli::cli_alert_success("Setup completed")
    cli::cli_ul(c(
      "v" = "{length(libs)} package{?s} loaded: {.pkg {libs}}",
      "v" = "Theme: {.fn theme_classic}"
    ))
    cli::cli_rule()
  } else {
    cli::cli_abort("Something is missing")
  }
}

dependencies()
