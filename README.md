# Field Guide to Statistics

*Field Guide to Statistics* (FGS) is a series of short weekly essays by
Elena Moltchanova on statistical ideas that are easy to state, easy to
misuse, and worth thinking about carefully: residuals, expectations,
intervals, models and the assumptions hiding behind them.

The essays are first published on
[LinkedIn](https://www.linkedin.com/in/elena-moltchanova-5189915/). This
repository collects them as PDFs, together with the R code for the essays where
running it yourself is worthwhile.

## Essays

**FGS01 · [What are the odds?](essays/FGS01.pdf)**
*11 August 2026*

What are the chances of two people having the same birthday, or of three
people sharing the jackpot? Journalists love to ask statisticians questions
like these. Here are some answers.

**FGS02 · [ANOVA and research questions](essays/FGS02.pdf)**
*18 August 2026*

An essay about interesting research questions, which often get obscured by
the instinct to do ANOVA.

**FGS03 · [Why I rarely recommend power analysis](essays/FGS03.pdf)**
*25 August 2026*

Reflections on my experience of doing power analysis (also known as sample
size calculation), and why I rarely recommend it, especially for postgraduate
projects.

**FGS04 · [The Problem of Points](essays/FGS04.pdf)**
*1 September 2026*

The problem of points is a charming statistical puzzle which has interested
some very great mathematicians over the years. Despite its apparent
simplicity, there are different ways to approach it, and different answers.
It also raises questions about fairness, equity and equality which go beyond
probability theory, which makes it a nice little problem to give to a class.

**FGS05 · [Regression variable selection one at a time and why it is not a good idea](essays/FGS05.pdf)**
*8 September 2026* · [R code](essays/FGS05.R)

An illustration of why using pairwise simple regressions to select variables
for the eventual model is not a good idea.

**FGS06 · [Simple Regression and Simpson's Paradox](essays/FGS06.pdf)**
*15 September 2026* · [R code](essays/FGS06.R)

Another simple illustration of why using pairwise simple regressions to select
variables for the eventual model is not a good idea.

**FGS07 · [Beyond Statistical Significance vs. Practical Significance](essays/FGS07.pdf)**
*22 September 2026*

The difference between statistical significance and practical significance is
an oft-repeated story. Those who work in epidemiology and adjacent areas will
hopefully also be familiar with the difference between changes in relative
risk and changes in absolute risk. But what about the implications for an
individual versus the implications for a population?

**FGS08 · [How to make (almost) everyone (look) better than average](essays/FGS08.pdf)**
*29 September 2026*

You know that fabulous managerial aspiration for everyone to be above
average? Well… I've worked out how to achieve it.

**FGS09 · [Help: My Data are not Normal!](essays/FGS09.pdf)**
*6 October 2026* · [R code](essays/FGS09.R)

Many requests for help I receive in my statistical consulting job contain the
words "my data are not normal". My reflections on why this is (usually) not
really a problem.

**FGS10 · [Power Analysis and a Pizza Party](essays/FGS10.pdf)**
*13 October 2026*

According to textbooks, in power analysis one is given the necessary
information to produce the required sample size. In real life, one is often
asked to justify a sample size already chosen by the research team. Today's
thoughts are about making do with two pizzas for a rather large gathering.

**FGS11 · [Should I do ANOVA or regression?](essays/FGS11.pdf)**
*20 October 2026*

My answer to the frequently asked question "Should I do ANOVA or regression?"

**FGS12 · [Star Plots and Chernoff Faces](essays/FGS12.pdf)**
*27 October 2026* · [R code](essays/FGS12.R)

Rather whimsical visualisation tools which may nevertheless come in quite
handy.

**FGS13**
*There is no FGS13, for the same reason some buildings have no 13th floor.*

**FGS14 · [Seasonal Phenomena and Trigonometric Functions](essays/FGS14.pdf)**
*3 November 2026* · [R code](essays/FGS14.R)

Seasonality is a common feature of many environmental, ecological and
physiological datasets. We often encounter annual cycles, but seasonal
patterns can also be monthly, weekly or diurnal. My favourite way of modelling
them is with trigonometric functions. Here's how.

**FGS15 · [How to Reach 95% Accuracy](essays/FGS15.pdf)**
*10 November 2026*
In my consulting practice, clients often ask for 95% accuracy. They want their
yield prediction to be 95% correct. They want a model to predict the weight
loss resulting from a certain amount of exercise with 95% accuracy. While this
may sound like a very straightforward request, it can often be anything but.
Here's why.

**FGS16 · [How Not to Record Your Data](essays/FGS16.pdf)**
*17 November 2026*

In introductory workshops, I often get asked about file formats, but not so
often about how to actually organise and encode data. Sometimes it is a matter
of taste. In other cases, it is a matter of survival. Sometimes quite
literally.

**FGS17 · [Separation and what to do with it](essays/FGS17.pdf)**
*24 November 2026* · [R code](essays/FGS17.R)
How to recognise separation in logistic regression (and no, ignoring it is not
a good option).

**FGS18 · [Fifty Cars and Three Models. The Trouble with Residuals](essays/FGS18.pdf)**
*1 December 2026* · [R code](essays/FGS18.R)

In the world of neural networks and LLMs, students rarely get excited by the
idea of regression. Yet even a linear regression with just one predictor and
one response variable can contain a wealth of nuance. Why assumptions about
residuals matter a lot.

**FGS19 · [The Derangements of Secret Santa](essays/FGS19.pdf)**
*8 December 2026*

How hard can it be to get a random Secret Santa allocation work on the first try? And what does it have to do with the Poisson distribution?

## Files

All files are in a single folder, [`essays/`](essays/), named by essay number:
`FGS18.pdf` is the essay itself, and `FGS18.R` its R code. R code is provided
for essays that fit a model or create an illustrative dataset; for the others,
the code only draws the figures. Any data files a script needs are in the same
folder.

To run a script, open it in [RStudio](https://posit.co/download/rstudio-desktop/)
(or plain [R](https://r-project.org/)) and run it. Packages used are loaded at
the top of each script and are available from CRAN.

To get everything at once, click the green **Code** button at the top of this
page and choose **Download ZIP**.

## Feedback

Comments, questions and corrections are welcome: please
[open an issue](https://github.com/ANOVA-droid/Field-Guide-to-Statistics/issues) or get in touch on LinkedIn.

## Licence

The essays (text and figures) are licensed under
[CC BY-ND 4.0](https://creativecommons.org/licenses/by-nd/4.0/): you may share
them with attribution, but not distribute modified versions. The R code is
licensed under the [MIT licence](LICENSE), so you are free to reuse and adapt
it.
