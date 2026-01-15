# Preprocessing script: Combine and preprocess FutureLearn step activity data

# ------------------------------------------------------------
# 1. COMBINE STEP ACTIVITY DATA
# Merge all 7 course runs into a single dataframe
# ------------------------------------------------------------

step_activity_all <- bind_rows(
  cyber.security.1_step.activity,
  cyber.security.2_step.activity,
  cyber.security.3_step.activity,
  cyber.security.4_step.activity,
  cyber.security.5_step.activity,
  cyber.security.6_step.activity,
  cyber.security.7_step.activity,
  .id = "course_id"
) |>
  # Convert course_id to integer
  
  mutate(course_id = as.integer(course_id)) |>
  # Parse datetime columns
  mutate(
    first_visited_at = as.POSIXct(first_visited_at, 
                                  format = "%Y-%m-%d %H:%M:%S", 
                                  tz = "UTC"),
    last_completed_at = as.POSIXct(last_completed_at, 
                                   format = "%Y-%m-%d %H:%M:%S", 
                                   tz = "UTC")
  ) |>
  # Remove records with missing learner_id
  filter(!is.na(learner_id))

# Cache the combined dataset
cache("step_activity_all")

# ------------------------------------------------------------
# 2. CREATE STEP SUMMARY
# Aggregate step-level metrics for analysis
# ------------------------------------------------------------

step_summary <- step_activity_all |>
  # Group by week and step
  group_by(week_number, step_number) |>
  # Calculate engagement metrics
  summarise(
    learners_visited = n_distinct(learner_id),
    learners_completed = sum(!is.na(last_completed_at)),
    completion_rate = round(learners_completed / learners_visited * 100, 1),
    .groups = "drop"
  ) |>
  # Sort and add step order
  arrange(week_number, step_number) |>
  mutate(step_order = row_number())

# Cache the summary dataset
cache("step_summary")