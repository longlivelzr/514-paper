# Project Memo

## Exact Project Requirements

- Course context: MATH/CS 514 final project.
- Project type: 4--5 page course final project, not a publication-style research paper.
- Main topic: numerical simulation of the Lotka--Volterra predator--prey model using the classical fixed-step fourth-order Runge--Kutta method.
- Official assignment-suggested model, verified from the user-supplied transcript
  `knowledge_base/extracted_text/final_project_description_514_transcript.tex`:

  \[
  x' = x(1-y), \qquad y' = \mu y(x-1), \qquad \mu>0.
  \]

- Required content:
  - physical/model interpretation,
  - numerical method description,
  - implementation description or pseudocode,
  - convergence evidence,
  - parameter or initial-condition dynamics,
  - plots.
- Citations are required for resources used.
- Formatting guidance from the transcript:
  - single-spaced,
  - 1 to 1.5 inch margins,
  - 12pt font,
  - Times, Times New Roman, Computer Modern, or similar.
- Constraints:
  - RK4 must be the main numerical method.
  - Do not use built-in black-box ODE solvers as the main computation.
  - Do not claim an exact closed-form solution unless verified.
  - Use a fine-step RK4 solution as the reference solution.
  - Code is submitted separately; do not include full MATLAB code in the paper body.
  - Keep any diffusion/generative-model connection to one short methodological paragraph only.

Source note: `sources/Final project description 514.pdf` appears scanned or otherwise not text-extractable by `pypdf`. The file `knowledge_base/extracted_text/final_project_description_514_transcript.tex` is now the verified planning transcript for assignment requirements. It should not be used as a scholarly citation in the final paper.

## Project Thesis

This project will show how the classical fixed-step RK4 method approximates the two-dimensional Lotka--Volterra predator--prey system and how step size affects both quantitative convergence and qualitative phase-plane behavior.

The paper should emphasize that RK4 is accurate and efficient for this smooth nonstiff system when the step size is chosen carefully, while numerical evidence is still needed because the system has oscillatory dynamics and no closed-form exact solution will be used.

## Model Definition

Use the assignment-suggested nondimensional predator--prey system:

\[
z(t)=\begin{bmatrix}x(t)\\y(t)\end{bmatrix}, \qquad
F(t,z,\mu)=
\begin{bmatrix}
x(1-y)\\
\mu y(x-1)
\end{bmatrix}.
\]

Here:

- \(x(t)\): prey population or normalized prey variable.
- \(y(t)\): predator population or normalized predator variable.
- \(\mu>0\): relative time-scale/growth-response parameter for the predator equation.

The 2023 Lotka--Volterra discretization paper verifies the broader classical dimensional predator--prey interpretation: prey-predator equations model two interacting species; \(x(t)\) and \(y(t)\) represent prey and predator populations; parameters are positive; and the nonnegative quadrant is the ecological domain.

Equilibria:

- \((0,0)\).
- \((1,1)\), the coexistence equilibrium.

The main simulation should use positive initial data away from equilibrium so that the solution exhibits predator--prey oscillations.

Source verification now supports the expected qualitative behavior: for the classical predator--prey system, trajectories away from axes/equilibrium are closed counterclockwise orbits around the coexistence equilibrium, and predator/prey densities oscillate periodically with amplitude/frequency depending on initial conditions.

## RK4 Role

RK4 is the central numerical method. It should be presented as a classical explicit one-step method for vector ODEs:

\[
z_{n+1}=z_n+\frac{h}{6}(k_1+2k_2+2k_3+k_4),
\]

with the four standard stages computed from \(F(t,z,\mu)\).

The paper should connect RK4 to:

- fourth-order convergence on a fixed interval for smooth solutions,
- explicit stage-by-stage implementation,
- step-size dependence,
- convergence evidence using a fine-step RK4 reference.

## Planned Paper Structure

1. Introduction
2. Lotka--Volterra model and physical interpretation
3. Numerical method: RK4 for a two-dimensional ODE system
4. Implementation and convergence experiment
5. Dynamical interpretation
6. Brief methodological connection to continuous-time generative modeling
7. Conclusion

## Expected Deliverables

- MATLAB script:
  - `src/lotka_volterra_rk4.m`
- Figures:
  - `figures/time_series.png`
  - `figures/phase_plane.png`
  - `figures/convergence_plot.png`
  - `figures/parameter_or_initial_condition_comparison.png`
- Tables:
  - `tables/convergence_table.csv`
  - `tables/convergence_table.tex`
- Paper files:
  - `draft/final_project.tex`
  - `draft/references.bib`
  - `build/final_project.pdf`
