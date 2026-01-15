# Cyber Security MOOC Learner Dropout Analysis

## Description

This project analyses learner dropout patterns in the FutureLearn "Cyber Security: Safety at Home, Online, and in Life" MOOC. Using data from seven course runs, we identify where learners drop out and which steps have the lowest completion rates. The analysis follows the CRISP-DM methodology and is structured using ProjectTemplate for reproducibility.

## Directory Structure
```
cyber-security-analysis/
├── cache/                 # Cached preprocessed data objects
├── config/                # ProjectTemplate configuration
│   └── global.dcf         # Project settings
├── data/                  # Raw FutureLearn data files (CSV)
├── munge/                 # Preprocessing scripts
│   └── 01-data-prep.R     # Data cleaning and aggregation
├── reports/               # Analysis reports
│   └── analysis.Rmd       # Main analysis report (R Markdown)
├── renv/                  # renv package library
├── renv.lock              # Package versions lockfile
├── .Rprofile              # renv activation script
├── cyber-security-analysis.Rproj  # RStudio project file
├── README.md              # This file
└── GitLog.txt             # Git commit history
```

## Project Setup

1. Open the `.Rproj` file in RStudio
2. Restore the package environment:
```r
   renv::restore()
```
3. Verify packages are installed:
```r
   renv::status()
```

## Project Execution

1. Ensure your working directory is the project root
2. Load the project:
```r
   library(ProjectTemplate)
   load.project()
```
3. Knit the report:
   - Open `reports/analysis.Rmd`
   - Click "Knit" or run:
```r
   rmarkdown::render("reports/analysis.Rmd")
```

## Author

Hoang Nguyen Lai

## Date

January 2025
