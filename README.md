# Measles SEIR Model with School-Term Forcing

This MATLAB project simulates measles transmission using an SEIR (Susceptible–Exposed–Infectious–Recovered) model.  
It aims to reproduce the seasonal, school-term-driven epidemic waves of the deterministic SEIR model described in:
  Allotey, C. (2017). A comparison of existing measles models. MSc thesis, University of Manitoba.
  https://mspace.lib.umanitoba.ca/items/ce6a3deb-a791-469f-96fd-b5172ef4cebe

## Overview
- **Model type:** Deterministic SEIR with demography (births = deaths, so the population is constant) and a 4-year recruitment delay before entry into S
- **Features:**
  - School-term forcing of transmission (`school_term_forcing.m`)
  - Vaccination at birth, switched on: a logistic ramp to 90% coverage (`v_fun` in `params_baseline.m`; this ramp is not from Allotey, who used historical coverage data). Because of the 4-year delay, coverage among new entrants reaches 45% at about year 14 of the simulation.
  - Adjustable initial conditions and simulation length
- **Outputs:** Plots of S, E, I, R populations, incidence (new infections per day), instantaneous \(R_0\), and vaccine coverage of new entrants. `main.m` does not save figures; the PNGs in `figures/` were exported once from a baseline 20-year run. The SEIR and R0 figures there are redrawn for readability (one panel per compartment; R0 zoomed to the first 2 years), so they differ from what `plot_timeseries.m` shows.

## Figures
Baseline run of `main.m` (20 years, default parameters).

**Incidence (new infections per day):** large school-term-driven epidemics roughly every 2 years, which stop after about day 5,000 as vaccinated children start entering S.

![Incidence](figures/incidence.png)

**SEIR states** (one panel per compartment, each on its own scale): S builds up between epidemics and drops sharply during each one, while E and I spike. After the epidemics stop, S rises slowly and R falls slowly.

![SEIR states](figures/seir_states.png)

**Instantaneous R0** (first 2 years only): about 36 in school terms and about 12 in holidays. The long low stretch each year is the summer holiday; the short dips are the other school breaks.

![Instantaneous R0](figures/R0_inst.png)

**Vaccine coverage of new entrants:** the logistic ramp to 90%, shifted by the 4-year recruitment delay.

![Vaccine coverage](figures/vaccine_coverage.png)

## Known limitations
- No fitting and no real data in this repo: parameter values come from Allotey (2017), where the death rate, R0, seasonal amplitude and reporting parameters are maximum-likelihood estimates fitted to London measles reports (1944–1964). Nothing here compares the output with observed cases or published figures.
- Simpler than Allotey's model: constant births and population instead of London's actual birth and population data, and no reporting model.
- No age structure: one well-mixed population. Following Allotey, children enter S at age 4 (school entry) and under-4s are not modelled, so `N` counts people aged 4 and over; `p.N` (2,445,368) is Allotey's initial population size N(0).
- The recruitment delay is a time shift, not a delay equation or infant compartment. It is exact only while births and population are constant.
- No stochasticity and no reporting/observation model.
- Fixed 365-day year; school holidays use the same day ranges every year.
