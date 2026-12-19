# -------------------------------------------------------- #
#
# File:        chapter_1.R
# Author:      Adam Malmén
# Date:        2026-12-19
#
# Description:
# Tables can be quite the mess to generate in R.
# Therefore this script contains code for generating nice
# descriptive and summary stat tables.
# -------------------------------------------------------- #

# Source dependencies:
source("Scripts/R/dependencies.R")


# --- 1.1 Case study: Using stents to prevent strokes --- #

# Load the stent30 and stent365 data:
data <- list(
  stent30 = openintro::stent30,
  stent365 = openintro::stent365
)
list2env(data, .GlobalEnv)

# Wrangle the data in order to get our table form:
stent30 <- stent30 |> rename(`30_days` = outcome)
stent365 <- stent365 |> rename(`365_days` = outcome)

# Get one data frame:
stent <- stent30 |>
  bind_cols(stent365 |> select(-group)) |>
  mutate(patient = row_number(group), .before = 1)

# Pivot:
stent_tab <- stent |>
  pivot_longer(
    c(`30_days`, `365_days`),
    names_to = "tid",
    values_to = "outcome"
  ) |>
  mutate(
    tid = factor(tid, levels = c("30_days", "365_days")),
    outcome = fct_relevel(outcome, "stroke"), # stroke first
    group = str_to_title(group)
  ) |>
  count(group, tid, outcome) |>
  arrange(tid, outcome) |>
  pivot_wider(names_from = c(tid, outcome), values_from = n, names_sep = "_") |>
  janitor::adorn_totals("row", name = "Total") |>
  as_tibble()

stent_tab
names(stent_tab) # Check col_names

col_names <- c("Group", "Stroke", "No event", "Stroke", "No event")

# 1. Using kable:
library(knitr)
library(kableExtra)

kable(stent_tab, col.names = col_names, align = "lrrrr") |>
  add_header_above(c(" " = 1, "30 days" = 2, "365 days" = 2)) |>
  kable_styling(full_width = TRUE) |>
  row_spec(3, bold = TRUE)

# 2. Using GT:
library(gt)

stent_tab |>
  gt() |>
  tab_spanner("30 days", columns = starts_with("30_days")) |>
  tab_spanner("365 days", columns = starts_with("365_days")) |>
  cols_label(
    group = "Group",
    ends_with("stroke") ~ "Stroke",
    ends_with("no event") ~ "No event"
  ) |>
  tab_style(cell_text(weight = "bold"), cells_body(rows = group == "Total"))
