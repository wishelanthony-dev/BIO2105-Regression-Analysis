# BIO2105-Regression-Analysis

**Course:** BIO2105: Biostatistics, FA 12 (Chapter 9: Correlation and Simple Linear Regression Analysis)
**Author:** Wishel Adrienne T. Anthony | **Section:** 4

## Project Objectives

This project uses R to carry out correlation and simple linear regression analyses on two built-in R datasets:

1. **Pearson's correlation and transformation invariance:** compute r with `cor()` and by the standardized average product formula, and show that r is unchanged under positive linear unit conversions.
2. **Simple linear regression:** fit OLS models, check that b1 = r * (sy / sx) and that the line passes through (x-bar, y-bar), and interpret R-squared.
3. **Inference:** test H0: beta1 = 0, build a 95% confidence interval for the slope, and compare 95% confidence and prediction intervals.
4. **Model diagnostics:** build the ANOVA table, verify SS_Total = SS_Regression + SS_Error and F = t^2, and check the linearity and normality assumptions using residual plots.

## Datasets

Both datasets are built into base R. No external files or packages are needed.

| Dataset | Description | Used for |
|---|---|---|
| `trees` | Girth (in), Height (ft), and Volume (cubic ft) of n = 31 felled black cherry trees | Part I: predict Volume from Girth |
| `women` | Average height (in) and weight (lbs) of n = 15 American women aged 30-39 | Part II: ANOVA and residual diagnostics |

## Repository Structure

```text
BIO2105-Regression-Analysis/
|-- README.md                          Project overview and reproduction steps
|-- BIO2105_Regression_Analysis.R      Commented R script covering all tasks
|-- BIO2105_Regression_Analysis.Rmd    R Markdown source (code + written interpretations)
|-- BIO2105_Regression_Analysis.pdf    Knitted report
```

## How to Reproduce the Analysis

1. Install [R](https://cran.r-project.org/) and [RStudio](https://posit.co/download/rstudio-desktop/).
2. Download or clone this repository:
   ```bash
   git clone https://github.com/wishelanthony-dev/BIO2105-Regression-Analysis.git
   ```
   ```
3. Open `BIO2105_Regression_Analysis.Rmd` in RStudio.
4. Click **Knit** (to HTML or PDF) to regenerate the full report. Knitting to PDF requires a LaTeX installation (for example, `tinytex::install_tinytex()`).
5. Alternatively, run the script directly:
   ```r
   source("BIO2105_Regression_Analysis.R")
   ```

## Notes

- All decimal estimates are rounded to four decimal places unless otherwise specified.
- The script uses base R only (`lm`, `cor`, `cor.test`, `confint`, `predict`, `anova`), so there are no package dependencies.
