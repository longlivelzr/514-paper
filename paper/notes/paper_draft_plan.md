# Paper Draft Plan

## Proposed Title

Numerical Simulation of the Lotka--Volterra Predator--Prey Model Using the Classical Fourth-Order Runge--Kutta Method

## Thesis Statement

This project uses the classical fixed-step RK4 method to simulate the Lotka--Volterra predator--prey system
\[
x'=x(1-y), \qquad y'=\mu y(x-1),
\]
and shows that, for \(\mu=1\) on \(t\in[0,20]\), RK4 captures the expected oscillatory phase-plane behavior while producing numerical convergence close to fourth order when compared with a fine-step RK4 reference.

## Section-by-Section Outline

1. Introduction
   - State assignment context: numerical simulation of an ODE system.
   - Introduce predator-prey dynamics and the Lotka--Volterra model.
   - State project goal: implement classical RK4, interpret dynamics, and verify convergence.

2. Lotka--Volterra Model and Physical Interpretation
   - Present \(x'=x(1-y)\), \(y'=\mu y(x-1)\), \(\mu>0\).
   - Define \(x(t)\) as prey density and \(y(t)\) as predator density.
   - Explain coexistence equilibrium \((1,1)\).
   - Briefly describe expected oscillations and phase-plane behavior.

3. Numerical Method: RK4 for a Two-Dimensional ODE
   - Present \(z=[x;y]\) and \(z'=F(t,z)\).
   - Give RK4 stage formulas and update formula.
   - Say the implementation uses fixed step sizes and no built-in ODE solver.
   - Mention expected fourth-order convergence for smooth solutions.

4. Implementation and Convergence Experiment
   - State parameters: \(\mu=1\), \(z_0=[1.5;0.5]\), \(t\in[0,20]\).
   - State \(h=\{0.2,0.1,0.05,0.025\}\).
   - Define fine-step RK4 reference with \(h_{\mathrm{ref}}=0.025/16\).
   - Define max Euclidean error and observed order formula.
   - Include convergence plot and convergence table.

5. Dynamical Interpretation
   - Include time-series figure.
   - Include phase-plane figure.
   - Use corrected wording: "Both populations initially increase, but the prey reaches its peak first; predator growth follows prey availability and peaks later."
   - Use cautious phase-plane wording: "closed-looking numerical orbit" or "phase portrait consistent with closed-orbit behavior."

6. Brief Methodological Connection to Continuous-Time Generative Modeling
   - One short paragraph only.
   - Allowed angle: numerical integration, step size, solver order, and stability matter in continuous-time dynamics.
   - Do not claim this project is a diffusion-model paper.

7. Conclusion
   - Summarize RK4 implementation, fourth-order convergence evidence, and predator-prey dynamics.
   - Mention code attached separately.

## Figure and Table Inclusion Plan

Core inclusions:

- `figures/time_series.png`
- `figures/phase_plane.png`
- `figures/convergence_plot.png`
- `tables/convergence_table.tex`

Recommended layout:

- Use `time_series.png` and `phase_plane.png` as the main dynamics figures.
- Use `convergence_plot.png` plus the convergence table for numerical evidence.
- Keep captions concise and interpretive.

## Optional Figure Decision

Optional:

- `figures/parameter_or_initial_condition_comparison.png`

Recommendation:

- Omit this figure if the draft exceeds 5 pages.
- If omitted, summarize in one sentence:
  "Additional positive initial conditions produced closed-looking numerical orbits around \((1,1)\); in the tested cases, \([1.5;0.5]\) and \([0.5;1.5]\) appeared nearly on the same orbit, while \([2.0;0.75]\) produced a larger orbit."
- Do not claim all three initial conditions produce different amplitudes.

## Citation Plan

- Use Süli and Mayers for RK4 formula, one-step methods, order/truncation-error/convergence framing, and vector ODE extension if needed.
- Use course notes for class-specific RK4 and project-aligned explanation, including one-step method, global error, truncation error, and convergence language.
- Use the 2023 Lotka--Volterra discretization paper for predator-prey model background, meanings of \(x(t)\) and \(y(t)\), nonnegative population domain, equilibria and qualitative closed-orbit behavior, and the warning that discretization can affect qualitative dynamics.
- Use Strogatz only as a supporting citation for phase-plane, fixed point/Jacobian, and conservative-system/closed-orbit language supported by uploaded pages.
- Do not cite `knowledge_base/` files.
- Do not cite the assignment transcript as a scholarly source.

## Exact Numerical Statements to Include

- The convergence study used a fine-step RK4 reference, not an exact solution.
- \(h_{\mathrm{ref}}=0.025/16=0.0015625\).
- The max Euclidean-norm errors were:
  - \(2.16\times 10^{-4}\) for \(h=0.2\),
  - \(1.44\times 10^{-5}\) for \(h=0.1\),
  - \(9.20\times 10^{-7}\) for \(h=0.05\),
  - \(5.82\times 10^{-8}\) for \(h=0.025\).
- The observed orders were approximately 3.91, 3.96, and 3.98.
- The observed orders are close to the expected fourth-order convergence of RK4.
- For \(z_0=[1.5;0.5]\), both populations initially increase, but prey peaks first and predator peaks later.
- The baseline phase portrait is a closed-looking numerical orbit around \((1,1)\).

## Claims to Avoid

- Do not call the fine-step RK4 reference an exact solution.
- Do not claim exact fourth-order convergence; say observed orders are close to 4.
- Do not claim RK4 exactly preserves closed orbits or invariants.
- Do not claim the numerical orbit is mathematically closed for all time.
- Do not claim publication-level novelty.
- Do not turn the project into a diffusion-model paper.
- Do not make Euler, Mickens, RKF, LADM, or decomposition methods central.
- Do not cite Strogatz as the direct source for the assignment predator-prey equations.
- Do not claim all three initial-condition comparison orbits have different amplitudes.

## Target 4--5 Page Strategy

- Keep the introduction short: about half a page.
- Keep model and RK4 method together under two compact sections.
- Use at most three figures in the main draft unless page length allows four.
- Prefer the convergence table in compact LaTeX form.
- If space becomes tight, omit `parameter_or_initial_condition_comparison.png`.
- Use one short paragraph for the continuous-time generative-model connection.
- Do not include full MATLAB code in the paper body.

## Next Drafting Prompt Recommendation

Use this next:

```text
Please read AGENTS.md and follow it strictly.

Now draft `draft/final_project.tex` and `draft/references.bib` using the verified notes:
- notes/project_memo.md
- notes/source_claim_map.md
- notes/experiment_plan.md
- notes/results_memo.md
- notes/paper_draft_plan.md

Keep the paper 4--5 pages.
Use the core figures:
- figures/time_series.png
- figures/phase_plane.png
- figures/convergence_plot.png
Use the convergence table:
- tables/convergence_table.tex
Treat `parameter_or_initial_condition_comparison.png` as optional and omit it if space is tight.

Do not include full MATLAB code in the paper.
Use a concise pseudocode description only if needed.
Do not call the fine-step RK4 reference exact.
Do not make diffusion models central.
Compile the LaTeX after drafting and report page count, warnings, and output PDF path.
```

