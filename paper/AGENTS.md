# MATH/CS 514 Final Project — Agent Instructions

## Core Principle

This repository is for a MATH/CS 514 final project paper.

The main project is:

**Numerical Simulation of the Lotka–Volterra Predator–Prey Model Using the Classical Fourth-Order Runge–Kutta Method (RK4).**

The official assignment-suggested model is:

\[
x' = x(1-y), \qquad y' = \mu y(x-1), \qquad \mu>0.
\]

This is a **4–5 page course final project**, not a research paper.

Optimize for:
1. mathematical correctness,
2. clean numerical implementation,
3. convergence evidence,
4. clear dynamics interpretation,
5. strict compliance with the course assignment.

Do **not** expand the project into:
- a broad literature review,
- a diffusion-model paper,
- a Mickens discretization paper,
- a decomposition-method paper,
- an RKF/LADM paper,
- a stiffness paper,
- a publication-style research article.

The main topic must remain:

\[
\boxed{\text{Lotka–Volterra predator–prey system + classical fixed-step RK4}}
\]

---

## Repository Structure

Use the current file names exactly as written below.  
Do **not** rename, simplify, move, or rewrite source file names unless the user explicitly asks.

```text
paper/
│
├── AGENTS.md
│
├── sources/
│   ├── Final project description 514.pdf
│   ├── Strogatz_Lotka_Volterra_Model_Nonlinear_Dynamics_and_Chaos.pdf
│   ├── Suli_Mayers_Runge_Kutta_chapter12.pdf
│   ├── arxiv_The Lotka–Volterra Dynamical System and its Discretization, Márcia Lemos-Silva and Delfim F. M. Torres, 2023.pdf
│   ├── 1994 An Accurate Solution to the Multispecies Lotka-Volterra Equations.pdf
│   └── Paul_2016_Numerical solution of Lotka Volterra prey predator model by using Runge–Kutta–Fehlberg method and Laplace Adomian decomposition method.pdf
│
├── course_notes/
│   ├── MATH_514_NOTE_WEEK_10.pdf
│   ├── MATH_514_NOTE_WEEK_11.pdf
│   ├── MATH_514_NOTE_WEEK_12.pdf
│   ├── MATH_514_NOTE_WEEK_13.pdf
│   ├── MATH_514_NOTE_WEEK_8_9.pdf
│   ├── MATH_514_NOTE_WEEK_6_7.pdf
│   └── MATH_514_NOTE_WEEK_4_5.pdf
│
├── reference_code/
│   ├── ForwardEuler.m
│   ├── ImprovedEuler.m
│   ├── stiff_sys.m
│   └── HW10_RK4_KOH.m
│
├── knowledge_base/
│   ├── extracted_text/
│   │   ├── suli_mayers_runge_kutta_pages_359_364.md
│   │   └── strogatz_lotka_volterra_model.md
│   └── notes/
│       └── lotka_volterra_rk4_literature_knowledge_base.md
│
├── notes/
│   ├── project_memo.md
│   ├── source_claim_map.md
│   ├── experiment_plan.md
│   ├── strogatz_scope_check.md
│   ├── progress.md
│   └── findings.md
│
├── src/
│   └── lotka_volterra_rk4.m
│
├── figures/
│
├── tables/
│
├── draft/
│   ├── final_project.tex
│   └── references.bib
│
└── build/
```

If some generated directories are missing, create only the necessary generated directories:

```text
knowledge_base/
notes/
src/
figures/
tables/
draft/
build/
```

Do not alter the user-provided file names in:

```text
sources/
course_notes/
reference_code/
```

---

## Source Priority

When using uploaded material, prioritize sources in this order:

1. `sources/Final project description 514.pdf`
2. `knowledge_base/notes/lotka_volterra_rk4_literature_knowledge_base.md`
3. `knowledge_base/extracted_text/suli_mayers_runge_kutta_pages_359_364.md`
4. `sources/Suli_Mayers_Runge_Kutta_chapter12.pdf`
5. `course_notes/MATH_514_NOTE_WEEK_10.pdf`
6. `course_notes/MATH_514_NOTE_WEEK_11.pdf`
7. `course_notes/MATH_514_NOTE_WEEK_12.pdf`
8. `course_notes/MATH_514_NOTE_WEEK_13.pdf`
9. `course_notes/MATH_514_NOTE_WEEK_8_9.pdf`
10. `course_notes/MATH_514_NOTE_WEEK_6_7.pdf`
11. `course_notes/MATH_514_NOTE_WEEK_4_5.pdf`
12. `knowledge_base/extracted_text/strogatz_lotka_volterra_model.md`
13. `sources/Strogatz_Lotka_Volterra_Model_Nonlinear_Dynamics_and_Chaos.pdf`
14. `sources/arxiv_The Lotka–Volterra Dynamical System and its Discretization, Márcia Lemos-Silva and Delfim F. M. Torres, 2023.pdf`
15. `reference_code/ForwardEuler.m`
16. `reference_code/ImprovedEuler.m`
17. `reference_code/HW10_RK4_KOH.m`
18. `reference_code/stiff_sys.m`
19. `sources/1994 An Accurate Solution to the Multispecies Lotka-Volterra Equations.pdf`
20. `sources/Paul_2016_Numerical solution of Lotka Volterra prey predator model by using Runge–Kutta–Fehlberg method and Laplace Adomian decomposition method.pdf`

Important:
- `knowledge_base/` files are derived summaries or extracted notes.
- Use `knowledge_base/` for navigation, synthesis, and planning.
- Do **not** use `knowledge_base/` as final citation evidence.
- For final mathematical or bibliographic claims, verify against the original PDFs.
- If `knowledge_base/` conflicts with a primary source PDF, the primary source wins.

---

## Primary vs Derived Source Rules

The repository may contain Codex-generated extracted text and notes:

```text
knowledge_base/extracted_text/
knowledge_base/notes/
```

These files are useful but are derived artifacts.

Use them as:
- navigation aids,
- project memory,
- outline support,
- fast summaries,
- source-to-claim planning.

Do not use them as:
- final citations,
- sole evidence for a mathematical claim,
- sole evidence for a bibliographic claim,
- replacement for the original PDF files.

When drafting the paper:
- cite primary sources, not the knowledge base;
- verify claims against original PDFs whenever possible;
- preserve uncertainty if a note says a source scope is uncertain.

Special Strogatz warning:
The uploaded Strogatz PDF appears to include Lotka–Volterra competition / rabbits-versus-sheep material plus phase-plane and conservative-system content. It may not be the exact predator–prey model pages.

Therefore:
- use Strogatz for phase-plane language, fixed points, Jacobian intuition, conservative systems, centers, and closed-orbit interpretation only if supported by the uploaded pages;
- do not automatically treat Strogatz as the direct source for the assignment’s predator–prey equations unless verified;
- use the 2023 Lotka–Volterra discretization paper as the main direct predator–prey background source if Strogatz is not directly about predator–prey in the uploaded pages.

---

## Source Usage Rules

Use each source only for its appropriate role.

| Source | Use for | Do not use for |
|---|---|---|
| `Final project description 514.pdf` | assignment requirements and official suggested ODE systems | mathematical theory |
| `Suli_Mayers_Runge_Kutta_chapter12.pdf` | RK4, one-step methods, order, truncation error, convergence framing | ecology or predator–prey background |
| `course_notes/` | class-specific definitions, ODE methods, RK, LMM, stiffness, BVP context | replacing textbook/source citations |
| `Strogatz_Lotka_Volterra_Model_Nonlinear_Dynamics_and_Chaos.pdf` | phase-plane, fixed point, Jacobian, conservative-system, center/closed-orbit language if verified | direct predator–prey source unless verified |
| `arxiv_The Lotka–Volterra Dynamical System and its Discretization, Márcia Lemos-Silva and Delfim F. M. Torres, 2023.pdf` | direct predator–prey background, phase portrait, closed orbits, periodic oscillation, qualitative effects of discretization | making Mickens or Euler the main topic |
| `1994 An Accurate Solution to the Multispecies Lotka-Volterra Equations.pdf` | optional numerical-analysis background, multispecies LV context, comparison with high-accuracy numerical solutions | main model explanation or RK4 theory |
| `Paul_2016_Numerical solution of Lotka Volterra prey predator model by using Runge–Kutta–Fehlberg method and Laplace Adomian decomposition method.pdf` | optional minor context that RK-family methods have been applied to LV systems | main citation, RK4 theory, exact-solution claims, or RKF/LADM focus |
| `ForwardEuler.m` | class coding style, step-size loop, plotting, max-error format | main method or mathematical model |
| `ImprovedEuler.m` | class coding style, improved Euler pattern, plotting style | main method |
| `HW10_RK4_KOH.m` | RK4 implementation pattern | chemical reaction content |
| `stiff_sys.m` | vector ODE implementation style and step-size/stability awareness | turning the project into a stiffness paper |

---

## Hard Project Constraints

These constraints are mandatory.

1. Main topic must remain **Lotka–Volterra + classical fixed-step RK4**.
2. Main numerical method must be classical RK4.
3. Do not replace RK4 with RKF, LADM, Mickens, `ode45`, `ode15s`, or another method unless explicitly asked.
4. Do not use built-in black-box ODE solvers as the main method.
5. A built-in solver may only be used as an optional sanity check and must be clearly labeled as such.
6. Do not include full MATLAB code in the paper body.
7. Code must be submitted separately.
8. The paper must include:
   - physical/model interpretation,
   - numerical method description,
   - implementation description or pseudocode,
   - convergence evidence,
   - parameter/initial-condition dynamics,
   - plots.
9. Do not invent exact solutions for the two-species Lotka–Volterra predator–prey system.
10. Use a fine-step RK4 solution as the reference solution if no closed-form exact solution is available.
11. Do not claim publication-level novelty.
12. Do not make diffusion models the main topic.
13. Any diffusion/generative-model connection must be a short methodological closing remark only.
14. Do not confuse Lotka–Volterra competition models with Lotka–Volterra predator–prey models.
15. If using Strogatz for dynamics language, verify whether the cited uploaded pages concern predator–prey, competition, phase-plane analysis, or conservative systems.
16. Do not turn the paper into a literature review.
17. Do not let 2016 RKF/LADM or 1994 decomposition methods dominate the narrative.

---

## Risk Boundaries

Do not modify these files unless explicitly instructed:

```text
sources/*
course_notes/*
reference_code/*
```

Do not rename source files.

Do not delete generated or user-provided files:

```text
knowledge_base/*
notes/*
src/*
figures/*
tables/*
draft/*
build/*
```

Do not run destructive commands:

```bash
rm -rf
git reset --hard
git clean -fd
```

Do not create git branches, commits, or worktrees without user confirmation.

Do not fabricate:
- citations,
- numerical results,
- convergence orders,
- figure descriptions,
- bibliography entries,
- exact solutions,
- claims about diffusion models,
- claims about source content not verified from files.

If a command fails:
1. report the exact command,
2. report the exact error,
3. stop,
4. do not silently switch methods.

Do not patch errors by changing the scientific question.

---

## Common Commands

Run commands from the repository root:

```text
paper/
```

### Inspect files

```bash
find . -maxdepth 3 -type f | sort
```

### Run MATLAB project code

Expected main script:

```bash
matlab -batch "run('src/lotka_volterra_rk4.m')"
```

If MATLAB is unavailable:
- do not fabricate outputs;
- report that MATLAB was unavailable;
- state the exact command the user should run manually.

### Compile LaTeX paper

Preferred:

```bash
latexmk -pdf -interaction=nonstopmode -outdir=build draft/final_project.tex
```

Fallback:

```bash
mkdir -p build
pdflatex -interaction=nonstopmode -output-directory=build draft/final_project.tex
bibtex build/final_project
pdflatex -interaction=nonstopmode -output-directory=build draft/final_project.tex
pdflatex -interaction=nonstopmode -output-directory=build draft/final_project.tex
```

If LaTeX compilation fails:
- report the first meaningful error;
- do not ignore missing figures;
- do not ignore unresolved citations;
- do not ignore overfull structural issues if they affect readability.

---

## Code Standards

All MATLAB code must follow these rules.

Main script path:

```text
src/lotka_volterra_rk4.m
```

Use clear variable names:

```matlab
mu
t0
tmax
hvalues
href
z0
z
t
err
observed_order
```

Represent the state as:

```matlab
z = [x; y]
```

Define the model as:

```matlab
F = @(t,z,mu) [z(1)*(1-z(2));
               mu*z(2)*(z(1)-1)];
```

Implement RK4 explicitly:

```matlab
k1 = F(tn, zn, mu);
k2 = F(tn + h/2, zn + h*k1/2, mu);
k3 = F(tn + h/2, zn + h*k2/2, mu);
k4 = F(tn + h,   zn + h*k3,   mu);

z_next = zn + h*(k1 + 2*k2 + 2*k3 + k4)/6;
```

Rules:
1. Do not use built-in ODE solvers for the main computation.
2. Keep helper functions at the bottom of the MATLAB file if using one file.
3. Keep code readable and student-level.
4. Avoid overengineering.
5. Do not use unnecessary classes or packages.
6. Save generated figures to:
   ```text
   figures/
   ```
7. Save generated tables to:
   ```text
   tables/
   ```
8. Export convergence results as:
   ```text
   tables/convergence_table.csv
   tables/convergence_table.tex
   ```

---

## Numerical Experiment Requirements

The project must generate at least these outputs:

1. Time-series plot:

```text
figures/time_series.png
```

2. Phase-plane plot:

```text
figures/phase_plane.png
```

3. Convergence plot:

```text
figures/convergence_plot.png
```

4. Parameter or initial-condition comparison:

```text
figures/parameter_or_initial_condition_comparison.png
```

5. Convergence table:

```text
tables/convergence_table.tex
```

Recommended step sizes:

```matlab
hvalues = [0.2, 0.1, 0.05, 0.025];
```

Recommended reference step:

```matlab
href = min(hvalues)/16;
```

Use the max Euclidean norm error at matching time points:

\[
E(h)=\max_n \|z_h(t_n)-z_{\mathrm{ref}}(t_n)\|_2.
\]

Observed order:

\[
p_h=\frac{\log(E(h)/E(h/2))}{\log 2}.
\]

Expected RK4 behavior:

\[
E(h)=O(h^4)
\]

on a fixed time interval for sufficiently smooth solutions.

If observed order is not close to 4:
- do not hide it;
- diagnose reference step size, time interval, matching grid, roundoff, or qualitative dynamics;
- do not fake a fourth-order table.

Reference solution must be labeled:

```text
fine-step RK4 reference
```

not:

```text
exact solution
```

unless a true exact solution is explicitly available and verified.

---

## Paper Structure

Target file:

```text
draft/final_project.tex
```

Use this structure:

1. Introduction
2. Lotka–Volterra model and physical interpretation
3. Numerical method: RK4 for a two-dimensional ODE system
4. Implementation and convergence experiment
5. Dynamical interpretation
6. Brief methodological connection to continuous-time generative modeling
7. Conclusion

The paper must stay within 4–5 pages unless the user asks otherwise.

Do not include full code in the paper.

A concise pseudocode block is allowed.

---

## Bibliography Strategy

Keep the bibliography lean.

Recommended core references:
1. Süli and Mayers — numerical ODE methods, one-step methods, RK4
2. 2023 Lotka–Volterra discretization paper — direct predator–prey background, phase portrait, closed orbits, periodic oscillations, discretization effects
3. Strogatz — phase-plane, fixed-point, Jacobian, conservative-system, center/closed-orbit language if verified from uploaded pages
4. 1994 SIAM Review paper — optional numerical-analysis background and high-accuracy numerical comparison context

Optional:
5. 2016 RKF/LADM paper — minor context only; do not let it dominate.

Do not cite a source for a claim it does not support.

If adding a citation:
- add it to `draft/references.bib`;
- cite it in `draft/final_project.tex`;
- ensure compilation resolves it.

Do not cite `knowledge_base/` files.

---

## Diffusion / Generative Modeling Boundary

A short methodological connection is allowed near the end.

Allowed claim style:
- Both diffusion-model samplers and RK4 simulations involve numerical integration of continuous-time dynamics.
- Solver order, step size, and stability are important in both settings.
- This project builds numerical ODE intuition that is methodologically relevant to later study of continuous-time generative models.

Forbidden claim style:
- Lotka–Volterra is a diffusion model.
- This project contributes to diffusion-model research.
- The RK4 simulation here improves generative modeling.
- The paper is about diffusion models.
- The predator–prey system is directly analogous to a score-based model.

The diffusion connection must be no more than one short paragraph unless the user explicitly asks to expand it.

---

## Required Pre-Draft Files

Before drafting the paper, create or update:

```text
notes/project_memo.md
notes/source_claim_map.md
notes/experiment_plan.md
notes/strogatz_scope_check.md
```

### `notes/project_memo.md`

Must include:
- exact project requirements,
- project thesis,
- model definition,
- RK4 role,
- planned paper structure,
- expected deliverables.

### `notes/source_claim_map.md`

Must map:
- source,
- useful claim,
- where it belongs in the paper,
- whether it is core or optional,
- whether it needs verification from original PDF.

### `notes/experiment_plan.md`

Must include:
- chosen \(\mu\),
- chosen initial conditions,
- time interval,
- step sizes,
- reference-solution strategy,
- error norm,
- observed-order formula,
- planned figures,
- planned table.

### `notes/strogatz_scope_check.md`

Must answer:
- Which uploaded Strogatz pages are directly about predator–prey, if any?
- Which uploaded Strogatz pages are about competition models?
- Which uploaded Strogatz pages are about general phase-plane, fixed-point, Jacobian, conservative-system, or closed-orbit ideas?
- Which Strogatz claims are safe to use in this paper?
- Which Strogatz claims should be avoided?

Do not draft the paper until these files exist.

---

## Recommended Workflow

Follow this order unless the user explicitly overrides it.

1. Read `AGENTS.md`.
2. Inspect repository file structure.
3. Read source priority list.
4. Inspect `knowledge_base/` if present.
5. Produce:
   ```text
   notes/project_memo.md
   notes/source_claim_map.md
   notes/experiment_plan.md
   notes/strogatz_scope_check.md
   ```
6. Wait for user approval or review.
7. Write or revise:
   ```text
   src/lotka_volterra_rk4.m
   ```
8. Run MATLAB script or report inability to run.
9. Generate:
   ```text
   figures/*.png
   tables/convergence_table.tex
   tables/convergence_table.csv
   ```
10. Inspect numerical results.
11. Only then draft:
   ```text
   draft/final_project.tex
   draft/references.bib
   ```
12. Compile LaTeX.
13. Produce final checklist.

Do not skip directly to code or paper drafting.

---

## Progress Tracking

Maintain:

```text
notes/progress.md
notes/findings.md
```

Update `notes/progress.md` after major tasks:
- source review complete,
- project memo complete,
- source claim map complete,
- experiment plan complete,
- Strogatz scope check complete,
- code written,
- code executed,
- figures generated,
- convergence table generated,
- draft written,
- draft compiled.

Update `notes/findings.md` with:
- useful source claims,
- source uncertainties,
- numerical anomalies,
- convergence observations,
- figure interpretations.

---

## Validation Checklist

After modifying MATLAB code, run or request the user to run:

```bash
matlab -batch "run('src/lotka_volterra_rk4.m')"
```

Then verify:

```text
figures/time_series.png
figures/phase_plane.png
figures/convergence_plot.png
figures/parameter_or_initial_condition_comparison.png
tables/convergence_table.tex
tables/convergence_table.csv
```

Also verify:
- errors are numeric;
- errors decrease as \(h\) decreases;
- observed order is computed correctly;
- reference solution is labeled as fine-step RK4 reference;
- no exact solution is falsely claimed.

After modifying LaTeX, run:

```bash
latexmk -pdf -interaction=nonstopmode -outdir=build draft/final_project.tex
```

Then verify:
- PDF builds successfully;
- paper is 4–5 pages;
- all figures appear;
- all citations resolve;
- no code dump appears in the paper body;
- diffusion paragraph is brief;
- no unsupported claims remain.

---

## Output Style

When responding to the user, use concise Chinese unless the user asks for English.

For implementation or review tasks, report:

1. files created or modified,
2. commands run,
3. validation result,
4. key decisions,
5. uncertainties,
6. next action.

Prefer Markdown tables for:
- source comparisons,
- checklists,
- experiment summaries,
- file-change reports.

Do not produce long background explanations unless the user asks.

Do not say the project is:
- novel,
- publication-ready,
- a contribution to diffusion models,
- a research paper.

If future research is mentioned, clearly separate it from the course project.

---

## Fail-Fast Rules

If a result cannot be verified, say so.

If a figure does not exist, do not describe it.

If convergence order is poor, report it and diagnose.

If source support is missing, mark the claim as unsupported.

If MATLAB, LaTeX, or file access fails, stop and report the error.

Do not silently change:
- model,
- method,
- file names,
- bibliography strategy,
- experiment definition,
- reference solution strategy.

Do not replace RK4 with another method without explicit user approval.

Do not use `ode45`, RKF, LADM, Mickens, or decomposition methods as the main method.

---

## Final Deliverables

The final deliverables should be:

```text
draft/final_project.tex
build/final_project.pdf
draft/references.bib
src/lotka_volterra_rk4.m
figures/time_series.png
figures/phase_plane.png
figures/convergence_plot.png
figures/parameter_or_initial_condition_comparison.png
tables/convergence_table.tex
tables/convergence_table.csv
```

The paper should mention that code is attached separately, but the full code must not appear in the paper body.