# Field Guide to Statistics

*Field Guide to Statistics* (FGS) is a series of short weekly essays by
Elena Moltchanova on statistical ideas that are easy to state, easy to
misuse, and worth thinking about carefully: residuals, expectations,
intervals, models and the assumptions hiding behind them.

The essays are first published on [LinkedIn](https://www.linkedin.com/in/elena-moltchanova-5189915/). This repository
holds each essay as a PDF for reading, together with an R script containing
its code, so you can rerun the analyses, reproduce the figures and experiment
for yourself.

## Essays

Click a title to read the essay, or **R code** to see the script behind it.

| No. | Title | Code | Published |
|:---:|-------|:----:|-----------|
| 01 | [What are the odds?](essays/FGS01-what-are-the-odds.pdf) | [R code](essays/FGS01-what-are-the-odds.R) | 11 Aug 2026 |
| 02 | [ANOVA and research question](essays/FGS02-anova-and-research-question.pdf) | [R code](essays/FGS02-anova-and-research-question.R) | 18 Aug 2026 |
| 03 | [Why I rarely recommend power analysis](essays/FGS03-why-i-rarely-recommend-power-analysis.pdf) | [R code](essays/FGS03-why-i-rarely-recommend-power-analysis.R) | 25 Aug 2026 |
| 04 | [The problem of points](essays/FGS04-problem-of-points.pdf) | [R code](essays/FGS04-problem-of-points.R) | 1 Sep 2026 |
| 05 | [Variable selection one at a time and why it is not a good idea](essays/FGS05-variable-selection-one-at-a-time.pdf) | [R code](essays/FGS05-variable-selection-one-at-a-time.R) | 8 Sep 2026 |
| 06 | [Simple regression and Simpson's paradox](essays/FGS06-simple-regression-and-simpsons-paradox.pdf) | [R code](essays/FGS06-simple-regression-and-simpsons-paradox.R) | 15 Sep 2026 |
| 07 | [Same finding – different interpretation](essays/FGS07-same-finding-different-interpretation.pdf) | [R code](essays/FGS07-same-finding-different-interpretation.R) | 22 Sep 2026 |
| 08 | [How to BAA](essays/FGS08-how-to-baa.pdf) | [R code](essays/FGS08-how-to-baa.R) | 29 Sep 2026 |
| 09 | [Help! My data are not normal](essays/FGS09-my-data-are-not-normal.pdf) | [R code](essays/FGS09-my-data-are-not-normal.R) | 6 Oct 2026 |
| 10 | [Power analysis and pizza party](essays/FGS10-power-analysis-and-pizza-party.pdf) | [R code](essays/FGS10-power-analysis-and-pizza-party.R) | 13 Oct 2026 |
| 11 | [Should I do ANOVA or regression?](essays/FGS11-anova-or-regression.pdf) | [R code](essays/FGS11-anova-or-regression.R) | 20 Oct 2026 |
| 12 | [Starplots and Chernoff faces](essays/FGS12-starplots-and-chernoff-faces.pdf) | [R code](essays/FGS12-starplots-and-chernoff-faces.R) | 27 Oct 2026 |
| 13 | *There is no FGS13, for the same reason some buildings have no 13th floor.* | | |
| 14 | [Seasonal phenomena](essays/FGS14-seasonal-phenomena.pdf) | [R code](essays/FGS14-seasonal-phenomena.R) | 3 Nov 2026 |
| 15 | [How to reach 95% accuracy](essays/FGS15-how-to-reach-95-percent-accuracy.pdf) | [R code](essays/FGS15-how-to-reach-95-percent-accuracy.R) | 10 Nov 2026 |
| 16 | [How not to encode missing data](essays/FGS16-how-not-to-encode-missing-data.pdf) | [R code](essays/FGS16-how-not-to-encode-missing-data.R) | 17 Nov 2026 |
| 17 | [Complete separation in logistic regression](essays/FGS17-complete-separation-in-logistic-regression.pdf) | [R code](essays/FGS17-complete-separation-in-logistic-regression.R) | 24 Nov 2026 |
| 18 | [Fifty cars and three models](essays/FGS18-fifty-cars-and-three-models.pdf) | [R code](essays/FGS18-fifty-cars-and-three-models.R) | 1 Dec 2026 |

## What's in the essays folder

All files live in a single folder, [`essays/`](essays/). For each essay there is

- a **PDF** of the essay, for reading in the browser or printing;
- an **R script (.R)** with all the code used in the essay, including the
  code for the figures;
- any **data files** the script needs.

Files belonging to the same essay share its number, for example
`FGS18-fifty-cars-and-three-models.pdf` and `FGS18-fifty-cars-and-three-models.R`.

## Running the code

The essays use [R](https://r-project.org/), most conveniently through
[RStudio](https://posit.co/download/rstudio-desktop/). To reproduce an essay's
analyses and figures, open its .R file in RStudio and run it. Packages used are
loaded at the top of each script and are available from CRAN.

To get everything at once, click the green **Code** button at the top of this
page and choose **Download ZIP**.

## Feedback

Comments, questions and corrections are welcome: please
[open an issue]([REPOSITORY URL]/issues) or get in touch on LinkedIn.

## Licence

The essays (text and figures) are licensed under
[CC BY-ND 4.0](https://creativecommons.org/licenses/by-nd/4.0/): you may share
them with attribution, but not distribute modified versions. The R code is
licensed under the [MIT licence](LICENSE), so you are free to reuse and adapt
it.
