# Numerical Results Memo

This memo records numerical results from `src/lotka_volterra_rk4.m`. It is not a paper draft.

## Simulations Run

- Model:
  \[
  x'=x(1-y), \qquad y'=\mu y(x-1).
  \]
- Main parameter and initial condition:
  - \(\mu=1\),
  - \(z_0=[1.5;0.5]\),
  - \(t\in[0,20]\).
- Main method:
  - classical fixed-step RK4,
  - state vector \(z=[x;y]\),
  - no built-in ODE solver.
- Baseline solution for dynamics plots:
  - \(h=0.025\).
- Convergence experiment:
  - \(h=\{0.2,0.1,0.05,0.025\}\),
  - reference solution is a fine-step RK4 reference with \(h_{\mathrm{ref}}=0.025/16\),
  - error metric is \(E(h)=\max_n\|z_h(t_n)-z_{\mathrm{ref}}(t_n)\|_2\) at matching time points,
  - observed order is \(p=\log(E(h)/E(h/2))/\log 2\).
- Initial-condition comparison:
  - \([1.5;0.5]\),
  - \([0.5;1.5]\),
  - \([2.0;0.75]\),
  - all with \(\mu=1\).

## Figure Interpretations

### `figures/time_series.png`

This figure shows \(x(t)\) and \(y(t)\) for the baseline RK4 solution. The prey and predator densities oscillate periodically. For the baseline initial condition \(z_0=[1.5;0.5]\), both populations initially increase, but the prey reaches its peak first; predator growth follows prey availability and peaks later. After predators become abundant, prey density decreases and the predator population later declines.

This is a good core paper figure because it directly connects the numerical solution to predator-prey interpretation.

### `figures/phase_plane.png`

This figure plots predator \(y\) versus prey \(x\) for the baseline solution. The trajectory forms a closed-looking numerical orbit around the coexistence equilibrium \((1,1)\). The initial condition \((1.5,0.5)\) and equilibrium are marked.

This is a good core paper figure because it shows the qualitative phase-plane behavior of the Lotka--Volterra system.

### `figures/convergence_plot.png`

This log-log plot shows the maximum error versus step size. The RK4 error curve nearly overlaps the plotted fourth-order reference slope, visually supporting fourth-order convergence.

This is a core paper figure because convergence evidence is required by the assignment.

### `figures/parameter_or_initial_condition_comparison.png`

This phase-plane figure compares three positive initial conditions for \(\mu=1\). The trajectories are closed-looking numerical orbits around \((1,1)\). The first two initial conditions, \([1.5;0.5]\) and \([0.5;1.5]\), appear to lie on nearly the same orbit, while \([2.0;0.75]\) produces a larger orbit.

This is useful for the dynamics interpretation requirement. If space is tight, this can be summarized briefly or omitted in favor of the baseline phase plane and convergence plot.

## Convergence Table

| \(h\) | Max error | Observed order |
|---:|---:|---:|
| 0.2 | \(2.15879182868838\times 10^{-4}\) | -- |
| 0.1 | \(1.4350770575218\times 10^{-5}\) | 3.91102402097411 |
| 0.05 | \(9.19512493218731\times 10^{-7}\) | 3.96411521897261 |
| 0.025 | \(5.82123490386135\times 10^{-8}\) | 3.98147203551865 |

The maximum error decreases rapidly as \(h\) is halved. The observed orders are approximately 3.91, 3.96, and 3.98, which is close to the expected fourth-order behavior of RK4.

## Why the Observed Order Is Not Exactly 4

The observed order should not be expected to equal exactly 4 because:

- the reference solution is a fine-step RK4 solution, not an exact solution;
- the comparison is made over a finite interval using floating-point arithmetic;
- the error is measured as a maximum over many time points, not at a single endpoint;
- nonlinear oscillatory systems can accumulate small phase differences;
- asymptotic fourth-order behavior is approached as \(h\) becomes sufficiently small.

The trend is nevertheless strong evidence of fourth-order convergence for this experiment.

## Predator-Prey Dynamics Interpretation

The numerical results show the expected predator-prey cycle:

- Starting from \(x(0)=1.5\), \(y(0)=0.5\), prey density is initially above equilibrium while predator density is below equilibrium.
- Both populations initially increase, but the prey reaches its peak first.
- Predator growth follows prey availability and peaks later.
- As predators become abundant, prey density decreases.
- Predator density then decreases after prey becomes scarce.
- The cycle repeats, producing oscillatory time series and closed-looking phase-plane orbits around \((1,1)\).

Different positive initial conditions can produce different orbit amplitudes around the same coexistence equilibrium. In the generated comparison figure, the first two initial conditions appear to lie on nearly the same orbit, while \([2.0;0.75]\) produces a larger orbit.

## Results to Include in the Final Paper

Include these as core results:

- `figures/time_series.png`: direct predator-prey oscillation interpretation.
- `figures/phase_plane.png`: closed-looking numerical orbit around \((1,1)\).
- `figures/convergence_plot.png`: visual convergence evidence.
- `tables/convergence_table.tex`: compact numerical convergence evidence.

Also include a concise description of the fine-step RK4 reference and the max Euclidean norm error.

## Optional Results if Space Is Tight

Optional:

- `figures/parameter_or_initial_condition_comparison.png`.

This figure is useful for showing dependence on initial conditions, but a 4--5 page paper may not have room for all figures. If omitted, mention the initial-condition comparison briefly in text using the baseline phase-plane intuition.

## Safe Numerical Statements for the Final Paper

- The convergence study used a fine-step RK4 reference with \(h_{\mathrm{ref}}=0.025/16\); it was not an exact solution.
- For \(h=0.2,0.1,0.05,0.025\), the maximum Euclidean-norm errors were approximately \(2.16\times 10^{-4}\), \(1.44\times 10^{-5}\), \(9.20\times 10^{-7}\), and \(5.82\times 10^{-8}\).
- The observed convergence orders were approximately 3.91, 3.96, and 3.98.
- The observed orders are close to the expected fourth-order convergence of RK4.
- The baseline solution with \(\mu=1\), \(z_0=[1.5;0.5]\), and \(h=0.025\) shows periodic predator-prey oscillations.
- The baseline phase portrait forms a closed-looking numerical orbit around the coexistence equilibrium \((1,1)\).
- In the initial-condition comparison, \([1.5;0.5]\) and \([0.5;1.5]\) appear to lie on nearly the same orbit, while \([2.0;0.75]\) produces a larger orbit.

## Claims Not to Make

- Do not call the fine-step RK4 reference an exact solution.
- Do not claim exact fourth-order convergence; say the observed orders are close to 4.
- Do not claim publication-level novelty.
- Do not claim RK4 preserves the continuous system's invariant exactly.
- Do not claim the numerical orbit is mathematically closed for all time.
- Do not claim the project is about diffusion models or improves diffusion-model solvers.
- Do not claim Euler, Mickens, RKF, LADM, or decomposition methods are part of the main method.
- Do not overgeneralize these results beyond the tested parameters, initial conditions, and time interval.
