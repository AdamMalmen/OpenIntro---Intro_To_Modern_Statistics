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


# ---- 1.1 Case study: Using stents to prevent strokes ----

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


# ---- 1.2 Data Basics ----

# Check the loan data:
openintro::loan50

# Replicate table 1.3:
openintro::loan50 |>
  select(
    loan_amount,
    interest_rate,
    term,
    grade,
    state,
    total_income,
    homeownership
  ) |>
  slice_head(n = 10) |>
  mutate(
    loan_amount = format(loan_amount, big.mark = ","),
    total_income = format(total_income, big.mark = ","),
    interest_rate = format(round(interest_rate, 2), nsmall = 2)
  ) |>
  kable(row.names = TRUE, align = "rrrllrl") |>
  kable_styling(full_width = TRUE)

# Replicate table 1.4:
# Generate look-up, and a mapping list for labels
col_lookup <- c(
  "loan_amount",
  "interest_rate",
  "term",
  "grade",
  "state",
  "total_income",
  "homeownership"
)
col_lbs <- list(
  loan_amount = "Amount of the loan recieved, in US dollars.",
  interest_rate = "Interest rate on the loan, in an annual percentage.",
  term = "The lenght of the loan, which is always set as a whole number of months.",
  grade = "Loan grade, which takes a values A through G and represents the quality of the loan and its likelihood of being repaid.",
  state = "US state where the borrower resides.",
  total_income = "Borrower's total income, including any second income, in US dollars.",
  homeownership = "Indicates whether the person owns, owns but has a mortgage, or rents."
)

# Create the table:
labelled::generate_dictionary(openintro::loan50) |>
  as_tibble() |>
  filter(variable %in% col_lookup) |>
  mutate(
    label = map_chr(variable, \(v) {
      pluck(col_lbs, v, .default = NA_character_)
    })
  ) |>
  select(variable, label, col_type) |>
  arrange(col_type) |>
  kable(
    row.names = FALSE,
    align = "lll",
    col.names = c("Variable", "Label", "Type")
  ) |>
  kable_styling() |>
  column_spec(1, monospace = TRUE)


# Replicate table 1.5:
usdata::county |>
  select(
    name,
    state,
    pop2017,
    pop_change,
    unemployment_rate,
    median_edu
  ) |>
  slice_head(n = 10) |>
  mutate(
    pop2017 = format(pop2017, big.mark = ",")
  ) |>
  kable(row.names = FALSE) |>
  kable_styling(full_width = FALSE)

# Replicate table 1.6:
col_lookup <- c(
  "name",
  "state",
  "pop2000",
  "pop2010",
  "pop2017",
  "pop_change",
  "poverty",
  "homeownership",
  "multi_unit",
  "unemployment_rate",
  "metro",
  "median_edu",
  "per_capita_income",
  "median_hh_income",
  "smoking_ban"
)

# Easy way:
col_lbs <- list(
  name = "Name of county.",
  state = "Name of state.",
  pop2000 = "Population in 2000.",
  pop2010 = "Population in 2010.",
  pop2017 = "Population in 2017.",
  pop_change = "Population change from 2010 to 2017 (in percent).",
  poverty = "Percent of population in poverty in 2017.",
  homeownership = "Homeownership rate, 2006-2010.",
  multi_unit = "Multi-unit rate: percent of housing units that are in multi-unit structures, 2006-2010.",
  unemployment_rate = "Unemployment rate in 2017.",
  metro = "Whether the county contains a metropolitan area, taking one of the values yes or no.",
  median_edu = "Median education level (2013-2017), taking one of the values below_hs, hs_diploma, some_college, or bachelors.",
  per_capita_income = "Per capita (per person) income (2013-2017).",
  median_hh_income = "Median household income.",
  smoking_ban = "Describes the type of county-level smoking ban in place in 2010, taking one of the values none, partial, or comprehensive."
)

col_lbs |>
  enframe(name = "Variable", "Description") |>
  unnest(Description) |>
  kable(row.names = FALSE) |>
  kable_styling() |>
  column_spec(1, monospace = TRUE)

# Hard way:
dict <- usdata::county |>
  labelled::generate_dictionary() |>
  filter(variable %in% col_lookup) |>
  mutate(
    label = map_chr(variable, \(v) {
      pluck(col_lbs, v, .default = NA_character_)
    })
  ) |>
  select(variable, label)
dict |> kable() |> kable_styling() |> column_spec(1, monospace = TRUE)


# Replicating figure 1.2: Somewhat improved
p <- usdata::county |>
  ggplot(aes(x = multi_unit, y = homeownership, color = multi_unit)) +

  # full scatterplot:
  geom_point(alpha = 0.3) +

  # Add Chattahoochee:
  geom_point(
    data = usdata::county |> filter(name == "Chattahoochee County"),
    color = "red",
    size = 3
  ) +

  # Label:
  geom_text(
    data = usdata::county |> filter(name == "Chattahoochee County"),
    aes(label = name),
    color = "red",
    hjust = -0.1
  ) +

  # lines:
  geom_segment(
    data = usdata::county |> filter(name == "Chattahoochee County"),
    aes(xend = multi_unit, yend = -Inf),
    color = "red",
    linetype = "dashed"
  ) +
  geom_segment(
    data = usdata::county |> filter(name == "Chattahoochee County"),
    aes(xend = -Inf, yend = homeownership),
    color = "red",
    linetype = "dashed"
  ) +

  scale_x_continuous(
    labels = scales::percent_format(scale = 1, accuracy = 1),
    breaks = scales::breaks_pretty(),
    expand = expansion(mult = 0)
  ) +
  scale_y_continuous(
    labels = scales::percent_format(scale = 1, accuracy = 1),
    breaks = scales::breaks_pretty(),
    expand = expansion(mult = 0)
  ) +

  labs(
    y = "Homeownership rate",
    x = "Percent of housing that are in multi-unit structures"
  ) +

  theme_linedraw() +
  theme(
    legend.position = "none",
    panel.grid = element_blank() # to get a very clean back-panel
  )
ggsave("Plots/fig1.2.pdf", p, device = "pdf", height = 8, width = 10)
