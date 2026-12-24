## -------------------------------------------------------- #
#
# File:        chapter_2.R
# Author:      Adam Malmén
# Date:        2026-12-20
#
# Description:
#
# -------------------------------------------------------- #

# Source the dependencies script:
source("Scripts/R/dependencies.R")


# ---- 2.1.5 Four Sampling Methods: ----

# This simply show how to perform four different types of sampling techniques:
# 1. Simple Random Sampling
# 2. Stratified Sampling
# 3. Cluster Sampling
# 4. Multi-stage Sampling

# We use a hypothetical case where we wish to sample swedish upper secondary students

# Population: 10 classes with 30 students in each:
set.seed(12345)
pop <- tibble(
    student = 1:300,
    class = rep(str_c("Class ", str_pad(1:10, width = 2, pad = "0")), each = 30)
)

# We want to draw 150 students from this population

# 1. Simple Random Sampling:
simple_random_sampling <- pop |>
    slice_sample(n = 150)

# 2. Stratified Sampling: 15 students from EVERY class (10 x 15 = 150)
stratified_sampling <- pop |>
    slice_sample(n = 15, by = class)

# 3. Cluster Sampling: ALL students from 5 random classes (5 x 30 = 150)
selected_clusters <- pop |>
    distinct(class) |>
    slice_sample(n = 5) |>
    pull(class)

cluster_sampling <- pop |>
    filter(class %in% selected_clusters)

# 4. Multistage Sampling: 6 random classes, then 25 students in each (6 x 25 = 150)
selected_classes <- pop |>
    distinct(class) |>
    slice_sample(n = 6) |>
    pull(class)

multistage_sampling_1 <- pop |>
    filter(class %in% selected_classes) |>
    slice_sample(n = 25, by = class) # Stratified within clusters

multistage_sampling_2 <- pop |>
    filter(class %in% selected_classes) |>
    slice_sample(n = 25) # Simple random sampling within clusters

# Compare the number of students per class for each method
comparison <- list(
    simple = simple_random_sampling,
    stratified = stratified_sampling,
    cluster = cluster_sampling,
    multistage_stratified = multistage_sampling_1,
    multistage_simple_random = multistage_sampling_2
) |>
    list_rbind(names_to = "method") |>
    count(method, class) |>
    pivot_wider(
        names_from = method,
        values_from = n,
        values_fill = 0
    )

comparison


# ---- 2.2 Experiments: ----

sample_pop <- tibble(
    id = 1:100,
    gender = sample(c("male", "female"), size = 100, replace = TRUE)
)

# Randomised Treatment: RCT (mimicks a coin toss)
rct <- sample_pop |>
    mutate(
        treatment = sample(
            c("Treatment", "Control"),
            size = n(),
            replace = TRUE
        )
    )

# Check balance:
rct |> count(treatment)

# Block randomization:
block_rct <- sample_pop |>
    mutate(
        treatment = sample(rep(
            sample(c("Treat", "Control")),
            length.out = n()
        )),
        .by = gender
    )

block_rct |> count(treatment)


# Or in a more tidyverse fashion:
block_rct <- sample_pop |>
    slice_sample(prop = 1) |>
    arrange(gender) |>
    mutate(treatment = rep(sample(c("Treat", "Control")), length.out = n()))

block_rct |> count(treatment)
