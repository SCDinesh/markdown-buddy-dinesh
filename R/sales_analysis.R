# =============================================================================
# sales_analysis.R
# Project : markdown-buddy-dinesh (BDA400 Assignment 1)
# Author  : Dinesh Samanthipudi Chinnikrishnan
#
# AI Assistance Declaration: I used Claude (Anthropic, Opus 5.5) for drafting
# the structure and comments of this script. Prompts used: see
# Appendix_AI_Prompts.md. I verified outputs using the stopifnot() cross-checks
# below and a manual spot-check of the printed tables. All final calculations
# are done by R code that I ran myself. I am responsible for the accuracy and
# originality of this work.
#
# Purpose : Generate a SYNTHETIC retail sales dataset and summarise revenue
#           by region and by month. No real or personal data is used.
# Inputs  : None (data is generated with a fixed random seed).
# Outputs : output/sales_data.csv, output/region_summary.csv,
#           output/monthly_summary.csv, output/revenue_by_region.png
# Requires: R >= 4.1, dplyr, ggplot2, readr
# =============================================================================

library(dplyr)
library(ggplot2)
library(readr)

# ---- 1. Generate synthetic data ---------------------------------------------
generate_sales <- function(n = 500, seed = 400) {
  set.seed(seed)
  tibble(
    order_id   = sprintf("ORD-%04d", seq_len(n)),
    order_date = sample(seq(as.Date("2025-01-01"), as.Date("2025-12-31"),
                            by = "day"), n, replace = TRUE),
    region     = sample(c("North", "South", "East", "West"), n, replace = TRUE),
    product    = sample(c("Laptop", "Monitor", "Keyboard", "Mouse"), n,
                        replace = TRUE),
    units      = sample(1:10, n, replace = TRUE),
    unit_price = round(runif(n, min = 10, max = 1500), 2)
  ) |>
    mutate(revenue = units * unit_price)
}

sales <- generate_sales()

# ---- 2. Validate data -------------------------------------------------------
stopifnot(
  nrow(sales) == 500,
  !anyNA(sales),
  all(sales$units >= 1),
  all(sales$unit_price > 0)
)

# ---- 3. Summaries -----------------------------------------------------------
region_summary <- sales |>
  group_by(region) |>
  summarise(
    orders          = n(),
    units_sold      = sum(units),
    total_revenue   = sum(revenue),
    avg_order_value = mean(revenue),
    .groups = "drop"
  ) |>
  arrange(desc(total_revenue))

monthly_summary <- sales |>
  mutate(month = format(order_date, "%Y-%m")) |>
  group_by(month) |>
  summarise(orders = n(), total_revenue = sum(revenue), .groups = "drop") |>
  arrange(month)

# Independent cross-check: both summaries must add back to the raw total.
stopifnot(
  isTRUE(all.equal(sum(region_summary$total_revenue), sum(sales$revenue))),
  isTRUE(all.equal(sum(monthly_summary$total_revenue), sum(sales$revenue))),
  sum(region_summary$orders) == nrow(sales)
)

print(region_summary)
print(monthly_summary)

# ---- 4. Visualise -----------------------------------------------------------
revenue_plot <- ggplot(region_summary,
                       aes(x = reorder(region, total_revenue),
                           y = total_revenue)) +
  geom_col(fill = "steelblue") +
  coord_flip() +
  labs(title = "Total Revenue by Region (synthetic data)",
       x = "Region", y = "Total revenue ($)") +
  theme_minimal()

# ---- 5. Save outputs --------------------------------------------------------
dir.create("output", showWarnings = FALSE)
write_csv(sales,           "output/sales_data.csv")
write_csv(region_summary,  "output/region_summary.csv")
write_csv(monthly_summary, "output/monthly_summary.csv")
ggsave("output/revenue_by_region.png", revenue_plot, width = 7, height = 4,
       dpi = 150)

message("Done. Files written to the output/ folder.")
