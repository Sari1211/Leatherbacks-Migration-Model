<sub>Reviewed Immigration-Model-Final</sub>

<sub>Authors Sara Costanzo & Fadly Muhammad</sub>

# Evolutionary rescue with immigration: a sea turtle case study

A stochastic simulation of how immigration from a constant source beach affects a sea-turtle population on a beach affected by warming.

**Research question:** How does the rate of immigration from a non-adapted source population affect the probability of evolutionary rescue and the establishment of the adapted type in a local population exposed to warming, and how do these outcomes depend on the advantage of the adapted type (s) and the severity of warming (r)?

## Project structure

| File | What it is for |
|------------------------------------|------------------------------------|
| `Immigration-Model Final.Rmd` | Report with all code: model, simulations, figures, tables and the Shiny app |
| `Immigration-Model Final.html` | Knitted report |
| `life_cycle.png` | Scheme 1 (life cycle of the model), used in the report |
| `Shiny Turtle - Model.png` | Screenshot of the Shiny app, used in the report |
| `prompts.md` | Our prompts to Claude and ChatGPT (see "Use of AI" in the report) |
| `README.md` | This file |

## Requirements and installation

- R (≥ 4.0), RStudio recommended
- R packages `rmarkdown` and `knitr` (to knit the report), `beeswarm` (figures) and `shiny` and `shinyWidgets` (Shiny app), installed once with:

``` r
install.packages(c("rmarkdown", "knitr", "beeswarm", "shiny", "shinyWidgets"))
```

## How to run

1.  Put all files in the same folder and open `Immigration-Model Final.Rmd` in RStudio.
2.  Click **Knit** to produce the report with all figures and tables. About 8,700 simulations of 200 generations are run, so this can take a few minutes.
3.  To use the Shiny app, first run all chunks above the app (they define `simulate_one_gen()` and `simulate_pop()`), then run the chunk `shiny-app` (set `eval = TRUE` in its header or run it line by line). A normal Knit creates a static document, so the app does not run there. Set `eval` back to `FALSE` before knitting.

All parameters are set in the chunk `model-parameters`. The random seed (20261126) is set there too, so every knit gives the same numbers. Change the seed to get other random runs.

## How the model works

Two populations, discrete non-overlapping generations, two types:

- `a`: non-adapted turtles (all local starters and all immigrants).
- `A`: adapted turtles. They arise only by mutation from `a`. They have an advantage `sel_coeff` over type `a`.

Both types lose a share `decay_rate` of their offspring because of warming. `decay_rate` is not a measured warming rate. The source population is constant and all of its turtles are type `a`.

**One generation** (`N = N_a + N_A`, `K = carrying_capacity`)

1.  Expected offspring per turtle. Crowding is soft, there is no hard cap:
    - type `a`: `1 − decay_rate − (sel_coeff − decay_rate) × N / K`
    - type `A`: `1 + sel_coeff − decay_rate − (sel_coeff − decay_rate) × N / K`
    - values below 0 are set to 0
2.  Number of offspring: `offsp_a ~ Poisson(N_a × expected a)` and `offsp_A ~ Poisson(N_A × expected A)`. The parents are replaced by their offspring.
3.  Mutation `a → A`: `mutants ~ Binomial(offsp_a, mut_rate)`. Mutants move from `a` to `A`.
4.  Immigration after reproduction: `immigrants ~ Poisson(N_source_a × mig_rate)`, all type `a`. So `N` can be above `K`.

This needs `sel_coeff > decay_rate`.

A simulation is called **rescued** if at generation 200 the beach holds at least 100 turtles and at least half of them are type `A`.

**Parameters used in the main simulations**

| Parameter | Meaning | Value |
|------------------------|------------------------|------------------------|
| `N_init_a`, `N_init_A` | Starting numbers of `a` and `A` | 100, 0 |
| `decay_rate` (r) | Share of offspring lost because of warming | 0.1 |
| `sel_coeff` (s) | Advantage of type `A` (s \> r) | 0.2 |
| `mut_rate` (u) | Probability of mutation `a → A` per offspring | 0.001 |
| `mig_rate` (m) | Expected immigrants per generation = m × `N_source_a` | 0 to 0.3 (several values) |
| `N_source_a` | Size of the source population (constant, all `a`) | 1000 |
| `carrying_capacity` (K) | Scale of crowding (not a hard limit) | 1000 |
| `max_gen` | Number of generations | 200 |
| `n_replicates` | Simulations per setting | 100 |

## Outputs

| Output | Content |
|------------------------------------|------------------------------------|
| Figure 1 | One example trajectory (m = 0.02) and, in grey, one simulation without immigrants |
| Figure 2, Table 1 | Final numbers of type `a`, type `A` and total for each immigration rate, and percentage of rescued simulations |
| Figure 3 | Zoom into the immigration rates around the switch point |
| Figure 4 | Heatmap of the share of rescued simulations: immigration rate vs. advantage s |
| Figure 5 | Heatmap of the share of rescued simulations: immigration rate vs. loss of offspring r |
| Figure 6, Table 2 | How fast (time until type `A` reaches half of the turtles) and how often this happens |
| Figure 7 | Screenshot of the Shiny app |

The Shiny app is an interactive version of the model with sliders for all parameters. It runs 10 simulations by default (the report uses 100), so its results are not directly comparable with the report.

## Assumptions and limitations

- Warming is not modelled as temperature. `decay_rate` stands for its effect on reproduction.
- All immigrants are type `a`. There is no real migration, only one-way immigration.
- Generations do not overlap. There is no age structure, no sex ratio and no temperature-dependent sex determination.
- `A` arises only by mutation, so adaptation is slow when `mut_rate` is low.
- The model is abstract and makes no quantitative predictions for wild sea-turtle populations.

## Authors and context

Fadly Muhammad and Sara Costanzo, Theoretical Ecology and Evolution, University of Bern, Fall 2026.
