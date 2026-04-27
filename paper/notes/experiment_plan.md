# Experiment Plan

## Model

Use the assignment-suggested nondimensional Lotka--Volterra predator--prey model:

\[
x' = x(1-y), \qquad y' = \mu y(x-1), \qquad \mu>0.
\]

State vector:

\[
z = \begin{bmatrix}x\\y\end{bmatrix}, \qquad
F(t,z,\mu)=
\begin{bmatrix}
z_1(1-z_2)\\
\mu z_2(z_1-1)
\end{bmatrix}.
\]

## Chosen Parameters and Initial Conditions

- Main parameter: \(\mu=1\).
- Main initial condition:

  \[
  z_0 = \begin{bmatrix}1.5\\0.5\end{bmatrix}.
  \]

Reasoning:

- \((1,1)\) is the coexistence equilibrium.
- \(z_0\) is positive and away from equilibrium, so it should generate visible predator--prey oscillations.
- \(\mu=1\) keeps the first experiment simple and symmetric enough for a 4--5 page course project.
- Source verification supports this choice: the 2023 Lotka--Volterra paper emphasizes positive population states, the nonnegative quadrant, closed orbits around coexistence, and dependence of oscillation amplitude/frequency on initial conditions.

## Time Interval

- Use \(t_0=0\).
- Use \(t_{\max}=20\) for convergence and main dynamics plots.

Reasoning:

- Long enough to show oscillatory dynamics.
- Short enough that convergence evidence is not dominated by long-time phase drift.

If the first numerical run shows too few or too many oscillations, adjust \(t_{\max}\) only after inspecting results.

Source verification did not require changing this interval. The interval remains a practical course-project choice rather than a source-mandated value.

## Step Sizes

Use the repository-recommended step sizes:

\[
h \in \{0.2,\ 0.1,\ 0.05,\ 0.025\}.
\]

Reference step:

\[
h_{\mathrm{ref}}=\frac{\min(h)}{16}=\frac{0.025}{16}=0.0015625.
\]

## Reference-Solution Strategy

Use a fine-step RK4 solution as the reference solution.

Required label:

> fine-step RK4 reference

Do not call this an exact solution.

Matching strategy:

- Choose \(h_{\mathrm{ref}}\) so that all coarse-grid time points align with the reference grid.
- Compare each coarse solution only at matching time points.

## Error Norm

Use the max Euclidean norm error over matching time points:

\[
E(h)=\max_n \|z_h(t_n)-z_{\mathrm{ref}}(t_n)\|_2.
\]

## Observed-Order Formula

For consecutive halved step sizes:

\[
p_h=\frac{\log(E(h)/E(h/2))}{\log 2}.
\]

Expected behavior:

\[
E(h)=O(h^4)
\]

for smooth solutions on a fixed interval, provided the reference solution is sufficiently accurate.

If observed order is not close to 4, diagnose rather than hide it:

- reference step may be too large,
- interval may be too long,
- grid matching may be wrong,
- roundoff or phase drift may influence the comparison.

## Planned Figures

1. `figures/time_series.png`
   - Plot \(x(t)\) and \(y(t)\) for the main run.
   - Use a representative small step such as \(h=0.025\).

2. `figures/phase_plane.png`
   - Plot \(y\) versus \(x\) for the main run.
   - Mark or mention the coexistence equilibrium \((1,1)\) if visually helpful.

3. `figures/convergence_plot.png`
   - Log-log plot of \(E(h)\) versus \(h\).
   - Include a fourth-order reference slope if appropriate.

4. `figures/parameter_or_initial_condition_comparison.png`
   - Preferred comparison: vary \(\mu\in\{0.5,1,2\}\) with the same initial condition.
   - Alternative if parameter plots are visually unclear: vary initial conditions while keeping \(\mu=1\).

## Planned Table

Create:

- `tables/convergence_table.csv`
- `tables/convergence_table.tex`

Columns:

- \(h\)
- \(E(h)\)
- observed order \(p_h\)

The first row's observed order can be blank or marked `--` because no previous halved step is available.

## Non-Goals for the Experiment

- Do not use `ode45`, RKF, LADM, Mickens, or decomposition methods as the main method.
- Do not include full MATLAB code in the paper.
- Do not fabricate convergence order.
- Do not convert the project into a stiffness study.
- Do not make Euler or Mickens discretization the main comparison. The 2023 paper may be used only as a warning that discretization choices can distort qualitative dynamics.

## Verification Status

The default experiment plan remains unchanged after source verification:

- \(\mu=1\),
- \(z_0=[1.5;0.5]\),
- \(t\in[0,20]\),
- \(h=\{0.2,0.1,0.05,0.025\}\),
- fine-step RK4 reference,
- max Euclidean norm error,
- observed order \(p=\log(E(h)/E(h/2))/\log 2\).
