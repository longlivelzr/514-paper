# Findings

## Assignment Requirements

- The project is a 4--5 page paper about an ODE system.
- Code must be attached as a separate file and not included in the paper body.
- Required paper components:
  - physical/model explanation,
  - numerical implementation using a Chapter 12 method,
  - convergence/performance evidence,
  - dynamics interpretation for chosen initial conditions and parameters,
  - plots are encouraged.
- The transcript lists the Lotka--Volterra option as
  \[
  x'=x(1-y), \qquad y'=\mu y(x-1), \qquad \mu>0.
  \]
- Resources used must be cited.
- The transcript is a planning aid, not a scholarly citation.

## Direct Predator--Prey Background

From `sources/arxiv_The Lotka–Volterra Dynamical System and its Discretization, Márcia Lemos-Silva and Delfim F. M. Torres, 2023.pdf`:

- Page 1: The paper concerns the Lotka--Volterra prey-predator model and emphasizes that discretization choice matters for qualitative behavior.
- Page 2: \(x(t)\) and \(y(t)\) represent prey and predator population sizes, respectively; parameters are positive.
- Page 2: The ecological domain is the nonnegative quadrant \(\mathbb{R}_+^2\).
- Page 2: The classical dimensional model has equilibria \((0,0)\) and \((\delta/\gamma,\alpha/\beta)\).
- Page 3: \((0,0)\) is a saddle point for positive parameters.
- Page 3: The coexistence equilibrium has pure imaginary eigenvalues in the linearized system.
- Page 4: Non-axis, non-equilibrium trajectories are closed orbits turning counterclockwise around coexistence.
- Page 4: Predator and prey densities oscillate periodically, and amplitude/frequency depend on initial conditions.
- Pages 6, 8, 18: Progressive Euler may distort qualitative dynamics, turning closed curves into spirals and potentially violating positivity.

Use this paper for predator--prey background and discretization caution only. Do not make Euler or Mickens the main topic.

## RK4 / One-Step Method Support

From `sources/Suli_Mayers_Runge_Kutta_chapter12.pdf`:

- Pages 321--323: One-step methods, truncation error, consistency, and convergence are connected.
- Page 323: Order \(p\) is defined by \(|T_n|\le Kh^p\) for sufficiently smooth solutions.
- Page 328: Classical RK4 formula is explicitly given.
- Page 329: The classical RK method is shown as fourth-order in the convergence comparison figure.
- Pages 342--343: Systems of ODEs can be treated by vector notation and vector norms.
- Pages 351--352: General Runge--Kutta methods use stage coefficients and Butcher tableaux; classical RK4 is explicit.

From `course_notes/MATH_514_NOTE_WEEK_10.pdf`:

- Page 1: Final project expectations match the transcript.
- Pages 8, 11: Mesh points, one-step methods, global error, and truncation error are course concepts.
- Pages 17--19: Consistency, convergence, and order of accuracy are stated for one-step methods.

From `course_notes/MATH_514_NOTE_WEEK_11.pdf`:

- Pages 3, 7--8: RK methods use intermediate evaluations and Butcher tableau data.
- Pages 9--11: RK4 formula and \(O(h^4)\) truncation error are stated; RK4 is treated as a strong accuracy/cost choice.

## Strogatz Scope

- Uploaded Strogatz pages do not directly verify the assignment predator--prey equations.
- Pages 156--159 cover a rabbits-versus-sheep competition model, not the predator--prey model.
- Pages 160--164 support general conservative-system, center, energy-contour, and closed-orbit language.
- Strogatz should be a supporting citation only.

## Optional Sources

- 1994 SIAM Review paper: optional numerical-analysis background for multispecies Lotka--Volterra and high-accuracy comparison with Runge--Kutta numerical solutions. Likely omit unless a short context sentence is needed.
- 2016 RKF/LADM paper: optional minor context that RK-family methods have been applied to prey-predator models. Likely omit to avoid distracting from fixed-step RK4.

## MATLAB Run Findings

- The script successfully ran manually with:
  ```bash
  matlab -sd "/Users/taku9rii/Desktop/paper" -logfile "/Users/taku9rii/Desktop/paper/logs/matlab_lotka_volterra_rk4.log" -batch "addpath(fullfile(pwd,'src')); lotka_volterra_rk4;"
  ```
- Required files generated:
  - `figures/time_series.png`
  - `figures/phase_plane.png`
  - `figures/convergence_plot.png`
  - `figures/parameter_or_initial_condition_comparison.png`
  - `tables/convergence_table.csv`
  - `tables/convergence_table.tex`
- Convergence table:

  | h | max error | observed order |
  |---:|---:|---:|
  | 0.2 | 2.15879182868838e-04 | NaN |
  | 0.1 | 1.43507705752180e-05 | 3.91102402097411 |
  | 0.05 | 9.19512493218731e-07 | 3.96411521897261 |
  | 0.025 | 5.82123490386135e-08 | 3.98147203551865 |

- Observed orders are approximately 3.91, 3.96, and 3.98, consistent with fourth-order RK4 convergence.
- No numerical logic was changed after these results.

## Robustness Patch Findings

- `src/lotka_volterra_rk4.m` now derives output directories from the script location:
  - `scriptDir = fileparts(mfilename('fullpath'))`
  - `projectRoot = fileparts(scriptDir)`
  - `figdir = fullfile(projectRoot, 'figures')`
  - `tbldir = fullfile(projectRoot, 'tables')`
  - `logdir = fullfile(projectRoot, 'logs')`
- The script now creates `figures`, `tables`, and `logs` under the project root if missing.
- Each `exportgraphics` call is preceded by `hide_axes_toolbars(gcf)` to suppress axes-toolbar/export interactivity warnings.
- The patch does not change:
  - model,
  - parameters,
  - RK4 formula,
  - convergence-error definition,
  - observed-order formula,
  - figure content,
  - table content.

## Numerical Results Memo Findings

- `notes/results_memo.md` summarizes the completed numerical experiment and should guide the results section of the final paper.
- The four generated figures were visually inspected:
  - `figures/time_series.png` shows periodic prey/predator oscillations. For \(z_0=[1.5;0.5]\), both populations initially increase, but prey reaches its peak first and predator peaks later.
  - `figures/phase_plane.png` shows a closed-looking numerical orbit around the coexistence equilibrium \((1,1)\), with the initial condition marked.
  - `figures/convergence_plot.png` shows RK4 errors nearly overlapping a fourth-order reference slope on a log-log plot.
  - `figures/parameter_or_initial_condition_comparison.png` shows positive initial conditions producing closed-looking numerical orbits around \((1,1)\). The first two initial conditions appear to lie on nearly the same orbit, while \([2.0;0.75]\) produces a larger orbit.
- Core final-paper results should include the time series, baseline phase plane, convergence plot, and convergence table.
- The initial-condition comparison is useful but optional if space is tight.
- Safe numerical statements:
  - errors are approximately \(2.16\times 10^{-4}\), \(1.44\times 10^{-5}\), \(9.20\times 10^{-7}\), and \(5.82\times 10^{-8}\);
  - observed orders are approximately 3.91, 3.96, and 3.98;
  - these orders are close to the expected fourth-order convergence of RK4.
- Avoid claiming the fine-step RK4 reference is exact or that RK4 exactly preserves closed orbits/invariants.
- Avoid claiming all three plotted initial conditions produce different amplitudes; the first two appear nearly identical in amplitude.

## Unresolved Uncertainties

- The original assignment PDF remains non-text-extractable with `pypdf`; the transcript is accepted for planning.
- The final paper should cite scholarly sources for model and method claims, not the transcript or knowledge-base notes.
- MATLAB executable was found at `/Applications/MATLAB_R2025b.app/bin/matlab`, but the CLI self-check did not complete in this Codex shell.
- The attempted self-check command was:
  ```bash
  /Applications/MATLAB_R2025b.app/bin/matlab -logfile "/Users/taku9rii/Desktop/paper/logs/matlab_selfcheck.log" -batch "disp('MATLAB_OK'); disp(version); disp(pwd);"
  ```
- The self-check log existed but was empty (`0B`), and no `MATLAB_OK` marker appeared.
- The observed running process was `/Applications/MATLAB_R2025b.app/.../MATLAB_maca64` plus a `MathWorksServiceHost` child process. The MATLAB process was stopped after it hung without log output.
- Codex still has not rerun MATLAB after the patch; the user should rerun manually to confirm the robustness patch removes the toolbar warnings.

## MATLAB Implementation Findings

- `src/lotka_volterra_rk4.m` now implements the assignment model
  \[
  x'=x(1-y), \qquad y'=\mu y(x-1)
  \]
  using the state vector \(z=[x;y]\).
- The script defines the model in the requested anonymous-function form:
  `F = @(t,z,mu) [z(1)*(1-z(2)); mu*z(2)*(z(1)-1)]`.
- The RK4 update is implemented explicitly through \(k_1,k_2,k_3,k_4\); no built-in ODE solver is used.
- The convergence experiment uses:
  - `mu = 1`,
  - `z0 = [1.5; 0.5]`,
  - `t0 = 0`,
  - `tmax = 20`,
  - `hvalues = [0.2, 0.1, 0.05, 0.025]`,
  - `href = min(hvalues)/16`,
  - fine-step RK4 reference, not exact solution,
  - max Euclidean norm error,
  - observed order \(p=\log(E(h)/E(h/2))/\log 2\).
- Expected generated outputs after MATLAB execution:
  - `figures/time_series.png`
  - `figures/phase_plane.png`
  - `figures/convergence_plot.png`
  - `figures/parameter_or_initial_condition_comparison.png`
  - `tables/convergence_table.csv`
  - `tables/convergence_table.tex`
