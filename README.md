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
- **Outputs:** Plots of S, E, I, R populations, incidence (new infections per day), instantaneous \(R_0\), and vaccine coverage of new entrants. Figures are not saved.

## Known limitations
- No fitting and no real data in this repo: parameter values come from Allotey (2017), where the death rate, R0, seasonal amplitude and reporting parameters are maximum-likelihood estimates fitted to London measles reports (1944–1964). Nothing here compares the output with observed cases or published figures.
- Simpler than Allotey's model: constant births and population instead of London's actual birth and population data, and no reporting model.
- No age structure: one well-mixed population. Following Allotey, children enter S at age 4 (school entry) and under-4s are not modelled, so `N` counts people aged 4 and over; `p.N` (2,445,368) is Allotey's initial population size N(0).
- The recruitment delay is a time shift, not a delay equation or infant compartment. It is exact only while births and population are constant.
- No stochasticity and no reporting/observation model.
- Fixed 365-day year; school holidays use the same day ranges every year.
