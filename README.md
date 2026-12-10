# Measles SEIR Model with School-Term Forcing

This MATLAB project simulates measles transmission using an SEIR (Susceptible–Exposed–Infectious–Recovered) model.  
It aims to reproduce the seasonal, school-term-driven epidemic waves described in the following paper:
  Allotey, C. (2017). A comparison of existing measles models.
  https://mspace.lib.umanitoba.ca/items/ce6a3deb-a791-469f-96fd-b5172ef4cebe

## Overview
- **Model type:** Deterministic SEIR with demography (births = deaths, so the population is constant) and a 4-year recruitment delay before entry into S
- **Features:**
  - School-term forcing of transmission (`school_term_forcing.m`)
  - Vaccination at birth, switched on: a logistic ramp to 90% coverage (`v_fun` in `params_baseline.m`). Because of the 4-year delay, coverage among new entrants reaches 45% at about year 14 of the simulation.
  - Adjustable initial conditions and simulation length
- **Outputs:** Plots of S, E, I, R populations, incidence (new infections per day), instantaneous \(R_0\), and vaccine coverage of new entrants. Figures are not saved.

## Known limitations
- No fitting and no real data: all parameters are taken from Allotey (2017), and nothing compares the output with observed cases or published figures.
- No age structure: one well-mixed population. People under 4 are not modelled, so `N` counts people aged 4 and over. It is not stated whether `p.N` (2,445,368) is meant as the total population or the over-4s.
- The recruitment delay is a time shift, not a delay equation or infant compartment. It is exact only while births and population are constant.
- No stochasticity and no reporting/observation model.
- Fixed 365-day year; school holidays use the same day ranges every year.
