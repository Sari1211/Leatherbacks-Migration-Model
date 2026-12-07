# Evolutionary rescue with migration: a sea-turtle case study

## THEE Research Practical 2026

**Authors:** Fadly Muhammad & Sara Costanzo\
**Date:** November 30, 2026

### Overview

This project analyzes how immigration affects the probability of evolutionary rescue in a population exposed to warming. It was conducted as part of the Theoretical Research Practical at the University of Bern.

In this scenario, a local nesting beach has warmed, so normal turtles (type `a`) leave fewer offspring than they need to replace themselves and the population declines. A heat-tolerant type (`A`) can arise from `a` by mutation and has a reproductive advantage. Every generation, a cool and constant source beach sends immigrants to the local beach, but all immigrants are normal turtles (type `a`). The simulations are used to assess whether the local population recovers and becomes dominated by heat-tolerant turtles, and how this depends on the immigration rate.

The base code for this project was provided by the [banklab](https://github.com/banklab/THEErp2025).

### Main Questions

The main question we want to answer is:

- How does immigration of non-adapted individuals from a constant source population affect the demographic recovery and the establishment of an adapted type in a local population exposed to warming?

  - Does increasing immigration always improve the chance of evolutionary rescue, or is there an intermediate immigration rate that works best?

  - How does the selective advantage of the adapted type (`sel_coeff`) change the effect of immigration?

  - How does the severity of warming (`decay_rate`) change the effect of immigration?

  - How long does it take until the adapted type makes up at least half of the population?

### Variables & Parameters

Following you will find a table containing the most important variables and parameters used in our model. All values are set once in the chunk `model-parameters`.

**Taken from the base model:**

| Name | Meaning |
|------------------------------------|------------------------------------|
| `N_a`, `N_A` | current number of non-adapted (type `a`) and adapted (type `A`) turtles on the local beach (change over time) |
| `N_init_a`, `N_init_A` | initial numbers of type `a` (100) and type `A` (0, no standing variation) |
| `decay_rate` | negative effect of warming on the offspring of type `a` (default 0.1, i.e. 10% below replacement) |
| `sel_coeff` | extra offspring of type `A` compared with type `a` (default 0.2; must be \> `decay_rate` to allow rescue) |
| `mut_rate` | probability that a type-`a` offspring becomes type `A` (default 0.001) |
| `max_gen` | number of generations simulated (200; a setting, not a model parameter; passed to `simulate_pop()` as the argument `t_max`) |

**Added to expand the model:**

| Name | Meaning |
|------------------------------------|------------------------------------|
| `mig_rate` | immigration rate: expected number of immigrants per generation = `mig_rate` × `N_source_a` (all immigrants are type `a`) |
| `N_source_a` | size of the cool source beach (1000 turtles; constant, all type `a`, not simulated) |
| `carrying_capacity` | K (1000): size at which a population of only type `A` stops growing; crowding reduces the offspring of both types, but it is not a hard upper limit |
| `migration_rates` | the eight immigration rates compared in the results (0 to 0.3, i.e. 0 to 300 immigrants per generation) |
| `heat_migration`, `heat_s`, `heat_r` | values compared in the two heatmaps: seven immigration rates (0 to 0.3), five values of `sel_coeff` (0.12 to 0.4) and four values of `decay_rate` (0.02 to 0.15) |
| `n_replicates` | number of simulations per parameter setting (100) |
| `seed` | random seed (20261126), so that the report gives the same results every time it is knitted |

### Packages needed...

To run the code, the following packages are required.

\- rmarkdown

\- knitr

\- beeswarm

To run the interactive Shiny app (optional), you also need:

\- shiny

\- shinyWidgets

If they have not been installed yet, you can do this as follows by using the command `install.packages(...)`:

\- `install.packages("rmarkdown")`

\- `install.packages("knitr")`

\- `install.packages("beeswarm")`

\- `install.packages("shiny")`

\- `install.packages("shinyWidgets")`

Our Markdown is intended to be knitted in the HTML version (just press **Knit** in RStudio). Knitting runs all simulations and takes about a minute or a few minutes, depending on the computer. The R version we used is printed in the report (section Implementation).

### Files and functions

To provide an overview of the various files in the repository, they are briefly listed and explained below:

| Name | Meaning |
|------------------------------------|------------------------------------|
| `README.md` | Md file creating this explanation for the repository. |
| `Sea-Turtle_Migration_Model_Report.Rmd` | The report notebook of our project, which runs the simulations and includes the actual code used for the project. |
| `Sea-Turtle_Migration_Model_Report.html` | The knitted html version of our report. |
| `Sea-Turtle_Migration_Model_Report.pdf` | The pdf version of our report (optional; knitting to pdf needs a LaTeX installation). |
| `AI prompts` | This file gives transparency about the use of AI during our project, showing all the AI prompts. |
| `Final_THEE-Sea-Turtle_Evolutionary_Rescue_Presentation.pptx` | The slides of our final presentation. All figures in it are made by the report (main text and Appendix B). |

### Structure overview of the code

The report notebook is broadly organized into the following sections:

- Title
- Authors
- Abstract
- Introduction
- Model & Methods
- Results
- Discussion
- Conclusion
- Author contributions & AI usage statement
- References
- Appendix A (complete analysis code)
- Appendix B (additional figures used in the presentation)

The actual code can be found in the Model & Methods and Results sections and contains six code sections (before them, the chunk `lifecycle` draws the life-cycle diagram, Figure 1):

1\. Model parameters and random seed (one chunk: `model-parameters`)

2\. Calculations for one generation of the population: reproduction, mutation and immigration (one chunk: `simulate-one-gen`, plus a quick check)

3\. Trajectory of the population over time (one chunk: `simulate-pop`)

4\. Example trajectory with 20 immigrants per generation (one chunk: `plot1-trajectory`)

5\. Analyses with varying model parameters: effect of migration, heatmaps for migration × selection and migration × warming, and time until adaptation (several chunks, each with its table or figure)

6\. Interactive Shiny app (one chunk: `shiny-app`; it is not run when knitting and can be started in RStudio after running the model chunks)

The Discussion also contains two short chunks (`analytical-check`, `branching-check`) that compare the simulation results with simple calculations from the model equations.

Appendix B contains the chunks for the extra presentation figures (all names start with `presfig-`). Each of them starts with `set.seed(seed)`, so they are reproducible and do not change any result in the main text.


