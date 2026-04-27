# Strogatz Scope Check

Sources checked:

- `knowledge_base/extracted_text/strogatz_lotka_volterra_model.md`
- `sources/Strogatz_Lotka_Volterra_Model_Nonlinear_Dynamics_and_Chaos.pdf`

Conclusion: for this specific Lotka--Volterra + RK4 course paper, Strogatz should be a supporting citation, not a core citation. The direct predator--prey background should come mainly from the 2023 Lotka--Volterra discretization paper and the assignment transcript should be used only for planning requirements.

## Which Uploaded Strogatz Pages Are Directly About Predator--Prey?

None verified.

The uploaded Strogatz excerpt does not directly present the assignment predator--prey equations

\[
x'=x(1-y), \qquad y'=\mu y(x-1).
\]

It also does not directly present the standard dimensional predator--prey system used in the 2023 paper:

\[
\dot x=\alpha x-\beta xy, \qquad \dot y=-\delta y+\gamma xy.
\]

## Which Uploaded Pages Are About Competition Models?

Uploaded PDF pages 156--159 are about a Lotka--Volterra competition example, "Rabbits versus Sheep."

Verified competition model from the extracted text:

\[
x'=x(3-x-2y), \qquad y'=y(2-x-y).
\]

Safe description of these pages:

- Two species compete for a limited food source.
- The model has fixed points \((0,0)\), \((0,2)\), \((3,0)\), and \((1,1)\).
- The text classifies fixed points using the Jacobian/eigenvalues.
- The coexistence point \((1,1)\) is a saddle in this competition model.
- Stable manifolds separate basins of attraction.
- Biological interpretation involves competitive exclusion.

These claims should not be transferred to the predator--prey model.

## Which Uploaded Pages Are About General Phase-Plane or Conservative-System Ideas?

- Page 156:
  - hyperbolic fixed points,
  - Hartman--Grobman theorem,
  - structural stability,
  - fragility of centers.

- Pages 157--159:
  - fixed-point solving,
  - Jacobian matrix,
  - eigenvalue classification,
  - local phase portraits,
  - stable manifolds,
  - basins of attraction,
  - separatrices.

- Pages 160--164:
  - conservative systems,
  - conserved quantities / first integrals,
  - absence of attracting fixed points in conservative systems,
  - centers,
  - energy contours,
  - closed orbits near isolated extrema of conserved quantities,
  - reversible systems.

## Strogatz Claims Safe to Use in This Paper

Safe, if used briefly and with page-appropriate citation:

- Two-dimensional ODEs can be interpreted through phase portraits.
- Fixed points can be studied by computing the Jacobian and eigenvalues.
- Hyperbolic fixed-point behavior is captured by linearization.
- Nonhyperbolic centers are delicate in general.
- Conservative systems can have conserved quantities and closed orbits.
- Closed orbits/centers are meaningful phase-plane structures.

Best use:

- Support general language in the dynamical interpretation section.
- Help explain what a phase portrait or center means.
- Use only after the direct predator--prey facts have been established from the 2023 paper.

## Strogatz Claims to Avoid

Avoid:

- Strogatz as the source for the assignment equations.
- Strogatz as direct predator--prey background for this uploaded excerpt.
- The rabbits-versus-sheep competition model as if it were predator--prey.
- Competitive exclusion conclusions for the predator--prey model.
- Competition-model fixed points \((0,2)\), \((3,0)\), and \((1,1)\) as if they belonged to the assignment model.
- Basin-boundary/separatrix extinction claims for the assignment model.

## Core or Supporting Citation?

Supporting citation only.

Reason:

- The uploaded pages are useful for general phase-plane and conservative-system concepts.
- They are not verified as direct support for the assignment's predator--prey equations.
- The 2023 Lotka--Volterra discretization paper gives direct predator--prey equations, population interpretation, equilibria, closed orbits, periodic oscillations, and discretization warnings.

