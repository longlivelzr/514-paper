# Progress

- [x] `AGENTS.md` read and project constraints confirmed.
- [x] Required pre-draft notes created:
  - `notes/project_memo.md`
  - `notes/source_claim_map.md`
  - `notes/experiment_plan.md`
  - `notes/strogatz_scope_check.md`
- [x] Assignment transcript added:
  - `knowledge_base/extracted_text/final_project_description_514_transcript.tex`
- [x] Assignment requirements verified from transcript.
- [x] 2023 Lotka--Volterra discretization paper inspected for direct predator--prey background.
- [x] Süli & Mayers Chapter 12 inspected for one-step/RK4/convergence support.
- [x] Week 10 and Week 11 course notes inspected for class-specific one-step/RK4/convergence support.
- [x] Strogatz uploaded excerpt scope verified.
- [x] 1994 and 2016 optional papers briefly inspected and assigned limited roles.
- [x] MATLAB RK4 code written:
  - `src/lotka_volterra_rk4.m`
- [x] MATLAB RK4 code executed manually by user.
- [x] Figures generated manually by user:
  - `figures/time_series.png`
  - `figures/phase_plane.png`
  - `figures/convergence_plot.png`
  - `figures/parameter_or_initial_condition_comparison.png`
- [x] Convergence table generated manually by user:
  - `tables/convergence_table.csv`
  - `tables/convergence_table.tex`
- [x] MATLAB script robustness patch applied:
  - project-root-based output paths,
  - axes toolbar/interactivity hidden before export.
- [x] Numerical results memo created:
  - `notes/results_memo.md`
- [x] Figure visual review incorporated into notes:
  - corrected baseline time-series interpretation,
  - corrected optional initial-condition comparison interpretation.
- [x] Paper draft plan created:
  - `notes/paper_draft_plan.md`
- [ ] Paper draft written.
- [ ] Paper compiled.

Current status: MATLAB RK4 implementation has run successfully manually and generated all required figures and tables. Numerical results and figure-review wording have been summarized in notes. The project is ready for paper drafting.

Manual validation command:

```bash
matlab -batch "run('src/lotka_volterra_rk4.m')"
```

More explicit manual command from the project root:

```bash
/Applications/MATLAB_R2025b.app/bin/matlab -batch "cd('/Users/taku9rii/Desktop/paper'); addpath(fullfile(pwd,'src')); run('src/lotka_volterra_rk4.m');"
```

User-confirmed successful command:

```bash
matlab -sd "/Users/taku9rii/Desktop/paper" -logfile "/Users/taku9rii/Desktop/paper/logs/matlab_lotka_volterra_rk4.log" -batch "addpath(fullfile(pwd,'src')); lotka_volterra_rk4;"
```
