# Reflection: Markdown Buddy

**Author:** Dinesh Samanthipudi Chinnikrishnan
**Course:** BDA400: Data Science Tools and Techniques
**Assignment:** 1, Markdown Buddy: Use AI to Draft and Format R Docs

> **AI Assistance Declaration:** I used Claude (Anthropic, Opus 5.5) for organising the outline of this reflection. Prompts used: see `Appendix_AI_Prompts.md`. I verified outputs by rereading every answer against my own experience of the assignment and editing it in my own words. All final calculations are done by myself. I am responsible for the accuracy and originality of this work.

---

## 1. How did AI help you create your documentation?

AI was most useful at the **start** of each step. When I asked what a good README for an R data analysis project should contain, it gave me a full list of sections (Overview, Installation, Usage, Example Code, Outputs, License) in seconds. I would otherwise have built that list by browsing several repositories. It also produced a first draft of the README and the R Markdown layout, so I could spend my time checking and improving content instead of typing boilerplate.

The refinement prompts were just as helpful. Asking it to add Installation, Example Code and License sections, then to suggest two clarity improvements, led to the Table of Contents and the data dictionary table. Both make the README easier to scan. For the `.Rmd` file, it suggested labelled chunks, a `setup` chunk with global options, `eval = FALSE` for install commands and a floating table of contents. These are R Markdown conventions I now understand and can reuse.

## 2. What limitations or errors did you notice in the AI output, and how did you fix them?

The AI output was a good starting point, but it was not ready to submit as it was:

- **Generic content:** The first README draft included a "Contributing" section and badge placeholders that made no sense for a one-person course project. I removed them.
- **Rendering details:** Code blocks inside a numbered list need to be indented, or GitHub breaks the list. I fixed this and confirmed it in GitHub's preview. I also made sure every code block had a language tag (`r`, `bash`, `text`) for syntax highlighting.
- **Accuracy:** The AI cannot know whether a package or function is actually used in my script. I checked every package name, file path and function in the README and `.Rmd` against `R/sales_analysis.R`.
- **Calculations:** Following the course rule, I did not let the AI compute anything. Every number in the tables and chart comes from knitting the `.Rmd`. The `stopifnot()` cross-check confirms that the region and monthly totals add back to the overall revenue.

Comparing the draft with the tidyverse `dplyr` README showed me what a professional README includes that the AI first left out, such as a clear project structure and a short, practical usage example near the top.

## 3. What did you learn about using AI ethically and effectively for documentation?

I learned that AI works best as a **design assistant**, not an answer generator. The quality of the output depended on how specific my prompts were. The seed–refine–critique pattern gave much better results than one large prompt, because each round fixed a specific weakness.

Ethically, the key responsibilities are **transparency** and **verification**. I disclosed the tool, model, date and prompts in every file and kept the full prompt history in an appendix, so a reader can see exactly what the AI contributed. I used only synthetic data, so no real or personal information was shared with the AI tool. Finally, I take responsibility for the final work: anything the AI wrote that I could not verify, I either checked or removed. In a real data science team, I would follow the same habits so colleagues can trust the documentation and reproduce the analysis.
