generate_horizontal_bar <- function(
  data,
  var,
  prop = FALSE,
  descending = TRUE,
  pallete = "steelblue"
) {
  # Labels and meta:
  var_lbs <- rlang::as_label(enquo(var)) |>
    str_to_title() |>
    str_replace_all("_", " ")

  # Data:
  if (descending) {
    data <- data |>
      mutate({{ var }} := fct_reorder({{ var }}, n))
  } else {
    data <- data
  }

  # Plot:
  plot <- data |>
    ggplot() +

    # If prop = TRUE
    (if (prop) geom_col(aes(x = prop, y = {{ var }}, fill = {{ pallete }}))) +
    (if (prop) {
      geom_text(
        aes(
          x = prop,
          y = {{ var }},
          label = scales::percent(prop, accuracy = 1)
        ),
        vjust = 0.5,
        hjust = -0.1
      )
    }) +

    # If prop = FALSE
    (if (!prop) geom_col(aes(x = n, y = {{ var }}, fill = {{ pallete }}))) +
    (if (!prop) {
      geom_text(aes(x = n, y = {{ var }}, label = n), vjust = 0.5, hjust = -0.1)
    }) +

    # Scales:
    (if (prop) {
      scale_x_continuous(
        labels = scales::label_percent(accuracy = 1),
        expand = expansion(mult = c(0, 0.15)),
        breaks = scales::breaks_pretty()
      )
    }) +
    (if (!prop) {
      scale_x_continuous(
        labels = scales::label_number(accuracy = 1),
        expand = expansion(mult = c(0, 0.15)),
        breaks = scales::breaks_pretty()
      )
    }) +
    scale_fill_identity() +

    labs(
      title = var_lbs,
      x = "",
      y = ""
    ) +

    # theme
    theme_classic()

  data
  plot

  return(list(data = data, plot = plot))
}
dat |>
  count(city) |>
  mutate(prop = n / sum(n)) |>
  generate_horizontal_bar(var = city, prop = TRUE)
