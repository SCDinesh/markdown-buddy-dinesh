# markdown-buddy-dinesh

> **AI Assistance Declaration:** I used Claude (Anthropic, Opus 5.5) for drafting and formatting this README, the R Markdown documentation and the reflection outline. Prompts used: listed in the [AI Assistance Disclosure](#ai-assistance-disclosure) section and in full in [`Appendix_AI_Prompts.md`](Appendix_AI_Prompts.md). I verified outputs using GitHub's Markdown preview, a knitted HTML preview of the `.Rmd` (R 4.6.2, rmarkdown), a comparison with the [dplyr README](https://github.com/tidyverse/dplyr), and the `stopifnot()` cross-checks in the script. All final calculations are done by myself. I am responsible for the accuracy and originality of this work.

A small, reproducible R project that generates a **synthetic retail sales dataset** and summarises revenue by region and by month. It was built for BDA400 Assignment 1, *Markdown Buddy*, to practise clear project documentation with AI assistance.

## Table of Contents

- [Overview](#overview)
- [Project Structure](#project-structure)
- [Requirements](#requirements)
- [Installation](#installation)
- [Usage](#usage)
- [Example Code](#example-code)
- [Outputs](#outputs)
- [Data](#data)
- [License](#license)
- [Author](#author)
- [AI Assistance Disclosure](#ai-assistance-disclosure)

## Overview

`R/sales_analysis.R` answers two questions about a simulated year of sales:

- Which **region** generates the most revenue?
- How does revenue change **month by month** in 2025?

The script validates the generated data, builds summary tables, cross-checks the totals and saves the results as CSV files and a chart.

## Project Structure

```text
markdown-buddy-dinesh/
├── R/
│   └── sales_analysis.R      # Main analysis script
├── sales_analysis.Rmd        # R Markdown documentation of the script
├── README.md                 # Project overview (this file)
├── Reflection.md             # Answers to the reflection questions
├── Appendix_AI_Prompts.md    # All AI prompts and key responses
├── LICENSE                   # MIT License
└── .gitignore
```

The `output/` folder is created when the script runs and is excluded from version control.

## Requirements

- [R](https://cran.r-project.org/) 4.1 or later
- [RStudio](https://posit.co/download/rstudio-desktop/) or [Posit Cloud](https://posit.cloud/) (recommended)
- R packages: `dplyr`, `ggplot2`, `readr`, plus `rmarkdown` and `knitr` to knit the documentation

## Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/SCDinesh/markdown-buddy-dinesh.git
   cd markdown-buddy-dinesh
   ```

2. Install the required packages in R:

   ```r
   install.packages(c("dplyr", "ggplot2", "readr", "rmarkdown", "knitr"))
   ```

## Usage

Run the analysis script from the project root:

```r
source("R/sales_analysis.R")
```

or from a terminal:

```bash
Rscript R/sales_analysis.R
```

To build the HTML documentation, knit `sales_analysis.Rmd` in RStudio (**Knit** button) or run:

```r
rmarkdown::render("sales_analysis.Rmd")
```

## Example Code

Generate a smaller dataset and view the revenue per region:

```r
library(dplyr)
source("R/sales_analysis.R")   # runs the analysis and defines generate_sales()

small <- generate_sales(n = 100, seed = 1)

small |>
  group_by(region) |>
  summarise(total_revenue = sum(revenue), .groups = "drop") |>
  arrange(desc(total_revenue))
```

## Outputs

| File | Description |
|------|-------------|
| `output/sales_data.csv` | Full synthetic dataset, one row per order |
| `output/region_summary.csv` | Orders, units, revenue and average order value by region |
| `output/monthly_summary.csv` | Orders and revenue by month |
| `output/revenue_by_region.png` | Bar chart of total revenue by region |

## Data

All data is **synthetic** and is generated inside the script with `set.seed(400)`. It contains no real or personal information, in line with the course AI usage rules.

| Column | Type | Description |
|--------|------|-------------|
| `order_id` | character | Order identifier (`ORD-0001` …) |
| `order_date` | Date | Random date in 2025 |
| `region` | character | North, South, East or West |
| `product` | character | Laptop, Monitor, Keyboard or Mouse |
| `units` | integer | Quantity ordered (1–10) |
| `unit_price` | numeric | Price per unit ($10–$1,500) |
| `revenue` | numeric | `units * unit_price` |

## License

This project is released under the [MIT License](LICENSE).

## Author

**Dinesh Samanthipudi Chinnikrishnan**
BDA400: Data Science Tools and Techniques, CDI College

---

## AI Assistance Disclosure

**Tool used:** Claude (Anthropic), model Opus 5.5, accessed through the Claude desktop app on December 2, 2026.

**Main prompts given** (the full list with key responses is in [`Appendix_AI_Prompts.md`](Appendix_AI_Prompts.md)):

1. *"Explain what sections a good GitHub README for an R data analysis project should include."*
2. *"Here's a summary of my R project: [summary]. Generate a professional README.md file using Markdown."*
3. *"Add sections for Installation, Example Code, and License. Keep tone concise and professional."*
4. *"Review the Markdown for syntax errors and suggest 2 improvements for clarity."*
5. *"Here's my R script description. Suggest Markdown formatting and code block examples."*
6. *"Add syntax highlighting and improve section organization (e.g., # Purpose, ## Inputs, ## Outputs)."*
7. *"Is the Markdown consistent with RMarkdown best practices?"*

**Changes made after reviewing the AI output:**

- Added a **Table of Contents** and a **Data** dictionary table (from the AI's two clarity suggestions).
- Added language tags (`r`, `bash`, `text`) to every code block so GitHub highlights them correctly.
- Added a **Project Structure** tree after comparing with the tidyverse `dplyr` README.
- Removed a "Contributing" section and badge placeholders that did not fit a single-author course project.
- Fixed numbered-list indentation so the code blocks under *Installation* render inside the list items.
- Checked every package name and function call against the actual script, and confirmed that all numbers in the outputs come from running the R code, not from the AI.
