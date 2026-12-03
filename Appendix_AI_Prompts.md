# Appendix: AI Prompts and Key Responses

> **AI Assistance Declaration:** I used Claude (Anthropic, Opus 5.5) for ideation, layout suggestions and writing assistance on the README, the R Markdown file and the reflection outline. Prompts used: listed below. I verified outputs using GitHub's Markdown preview, knitting the `.Rmd` to HTML with rmarkdown in R 4.6.2, comparison with the tidyverse `dplyr` README, and the `stopifnot()` cross-checks in the R code. All final calculations are done by myself. I am responsible for the accuracy and originality of this work.

| Item | Detail |
|------|--------|
| Tool | Claude (Anthropic) |
| Model / version | Opus 5.5 (`claude-opus-5-5`) |
| Interface | Claude desktop app |
| Date | December 2, 2026 |
| Data shared with AI | Assignment instructions and a description of the synthetic project only. No real or personal data. |

---

## Step 1: Understand Markdown Structure

### Seed prompt

> Explain what sections a good GitHub README for an R data analysis project should include.

**Key response (summary):** A strong README tells a reader what the project does, how to run it and what it produces. Recommended sections: Title and one-line description, Overview/Purpose, Project Structure, Requirements/Dependencies, Installation, Usage, Example Code, Outputs, Data description, License, Author/Contact. Optional: badges, Contributing, Citation.

### Refinement prompt

> Revise the sections list so it's concise and uses Markdown headers and bullet formatting.

**Key response (final outline used):**

```markdown
# Project Title
One-line description of the project.

## Overview
- Purpose of the analysis
- Questions answered

## Project Structure
- Folder tree of key files

## Requirements
- R version
- Required packages

## Installation
- Clone the repo
- Install packages

## Usage
- How to run the script
- How to knit the documentation

## Example Code
- Short, runnable snippet

## Outputs
- Files produced and what they contain

## Data
- Source (synthetic) and column dictionary

## License
## Author
## AI Assistance Disclosure
```

### Critique / validation prompt

> Check the Markdown syntax for correctness and readability.

**Key response (summary):** Syntax valid. Use only one `#` (H1) per document, keep heading levels sequential, leave a blank line before and after headings and lists, and tag fenced code blocks with a language.

**Verification check:** Compared with the README of the tidyverse [`dplyr`](https://github.com/tidyverse/dplyr) repository. dplyr uses Overview, Installation, Usage/examples, Getting help and Code of Conduct. It leads with a short description and installation, then gives a concrete example early. **Change made:** kept Installation and Usage near the top, added a Project Structure tree, and dropped "Getting help/Code of Conduct" as not relevant to a course project.

---

## Step 2: Generate the README.md

### Project summary given to the AI

> R project "markdown-buddy-dinesh". One script, `R/sales_analysis.R`, generates a synthetic retail sales dataset (500 orders, 2025, four regions, four products, fixed seed), validates it, summarises revenue by region and by month, cross-checks the totals, and saves CSV summaries and a bar chart to `output/`. Dependencies: R >= 4.1, dplyr, ggplot2, readr. Documentation in `sales_analysis.Rmd`.

### Seed prompt

> Here's a summary of my R project: [summary above]. Generate a professional README.md file using Markdown.

**Key response (summary):** Full README draft with Title, Overview, Requirements, Usage, Outputs and Author sections, plus a "Contributing" section and shields.io badge placeholders.

### Refinement prompt

> Add sections for Installation, Example Code, and License. Keep tone concise and professional.

**Key response (summary):** Added Installation (git clone + `install.packages()`), an Example Code snippet using `generate_sales()` with `group_by()`/`summarise()`, and an MIT License section linking to `LICENSE`.

### Critique / validation prompt

> Review the Markdown for syntax errors and suggest 2 improvements for clarity.

**Key response (summary):**

- *Syntax issue:* code blocks inside numbered list items must be indented 3 spaces or the list numbering restarts.
- *Improvement 1:* add a Table of Contents with anchor links.
- *Improvement 2:* add a data dictionary table describing each column.

**Changes I made:** applied both improvements, fixed list indentation, removed the Contributing section and badge placeholders, added language tags to all code blocks, and checked every file name and function against the real script.

**Verification check:** previewed `README.md` on GitHub, and confirmed that headers, the table of contents links, tables, lists and highlighted code blocks render correctly.

---

## Step 3: Document the R Script with R Markdown

### Seed prompt

> Here's my R script description: [same summary as Step 2]. Suggest Markdown formatting and code block examples.

**Key response (summary):** Use a YAML header (title, author, date, `html_document`), a Purpose section, tables for inputs and outputs, and one code chunk per script stage (load packages → generate → validate → summarise → plot).

### Refinement prompt

> Add syntax highlighting and improve section organization (e.g., # Purpose, ## Inputs, ## Outputs).

**Key response (summary):** Added `highlight: tango`, `toc: true`, `toc_float: true`, `number_sections: true`. Organised as `# Purpose` → `## Inputs` / `## Outputs` / `## Dependencies`, then `# Walkthrough`, `# How to Run the Script`, `# Session Info`.

### Critique / validation prompt

> Is the Markdown consistent with RMarkdown best practices?

**Key response (summary):** Mostly yes. Recommendations: (1) add a hidden `setup` chunk with `knitr::opts_chunk$set()`; (2) give every chunk a unique label; (3) use `eval = FALSE` for install/run commands that should not execute while knitting; (4) end with `sessionInfo()` for reproducibility; (5) use `knitr::kable()` for readable tables.

**Changes I made:** applied all five recommendations and added a `cross-check` chunk that confirms that the summary totals equal the raw total.

**Verification check:** knitted `sales_analysis.Rmd` with `rmarkdown::render()` in R 4.6.2 and confirmed that the headers, numbered sections, floating table of contents, highlighted code chunks, tables and plot render correctly, and that the `stopifnot()` checks pass.

---

## Reflection

### Prompt

> Help me outline answers to three reflection questions: how AI helped my documentation, what limitations or errors I found and how I fixed them, and what I learned about ethical and effective AI use.

**Key response (summary):** Suggested structuring each answer around specific examples from the assignment. **Changes I made:** rewrote each answer in my own words using my actual experience.

---

## Verification Log

All numbers below come from running the R code myself, not from the AI.

| Check | Method | Result |
|-------|--------|--------|
| Script runs end to end | `Rscript R/sales_analysis.R` (R 4.6.2, Windows) | Passed: 4 output files written to `output/` |
| Data validation | `stopifnot()`: 500 rows, no `NA`, units ≥ 1, prices > 0 | Passed |
| Independent cross-check | Region and monthly revenue totals each equal the raw total | Passed: grand total revenue **2,111,567** |
| Order count cross-check | Sum of region orders (133 + 116 + 125 + 126) = 500 | Passed |
| R Markdown renders | `rmarkdown::render("sales_analysis.Rmd")` | Passed: headers, numbered sections, TOC, code highlighting, tables and plot render |
| README renders | GitHub Markdown preview of `README.md` | Passed: headers, TOC links, tables, lists and code blocks render |
| Self spot-check | Region table: East has the highest revenue (570,288.70); West the lowest (475,836.50) | Matches the bar chart order |
