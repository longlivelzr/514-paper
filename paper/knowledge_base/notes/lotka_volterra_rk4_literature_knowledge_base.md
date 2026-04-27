# Lotka-Volterra + RK4 Literature Knowledge Base

Created for the Math 514 final project on numerical ODE systems.

Source PDFs:

- `/Users/taku9rii/Downloads/page359_364_Suli_Mayers_Runge_Kutta.pdf`
- `/Users/taku9rii/Desktop/paper/sources/Strogatz_Lotka_Volterra_Model_Nonlinear_Dynamics_and_Chaos.pdf`

Extracted page text is stored in:

- `/Users/taku9rii/Desktop/paper/knowledge_base/extracted_text/suli_mayers_runge_kutta_pages_359_364.md`
- `/Users/taku9rii/Desktop/paper/knowledge_base/extracted_text/strogatz_lotka_volterra_model.md`

## High-Level Takeaways for the Paper

The final paper can be framed as a numerical study of the Lotka-Volterra system using the classical fourth-order Runge-Kutta method. The mathematical story should combine two perspectives:

1. From numerical analysis: RK4 is an explicit four-stage Runge-Kutta method with fourth-order accuracy, but its absolute stability region is bounded. This matters when choosing step sizes and when discussing why RK4 is appropriate for nonstiff Lotka-Volterra experiments but not ideal for stiff ODE systems.
2. From nonlinear dynamics: Lotka-Volterra systems are best interpreted through the phase plane. Fixed points, Jacobians, stability type, basins of attraction, separatrices, centers, and closed orbits provide the language for explaining what the numerical solution is doing.

For a Math 514 paper, the strongest angle is not merely "use RK4 to plot predator and prey." A better thesis is:

> We use RK4 to simulate a Lotka-Volterra ODE system and study how step size affects the preservation of qualitative phase-plane behavior, including periodic or nearly periodic trajectories, phase portraits, and long-time numerical drift.

## Source 1: Suli & Mayers, Runge-Kutta / Stability Pages

### Page 1

Main content:

- Defines absolute stability for linear multistep methods through the roots of the associated stability polynomial.
- Defines the region of absolute stability as the set of complex values `lambda h` for which the method is stable.
- Defines A-stability: the stability region contains the whole left half-plane.
- States Dahlquist's second barrier theorem:
  - No explicit linear multistep method is A-stable.
  - No A-stable linear multistep method has order greater than 2.
  - The trapezium rule is the second-order A-stable linear multistep method with the smallest error constant.
- Shows why the trapezium rule is A-stable for the scalar test problem.

Paper use:

- This page gives the stability vocabulary. In the paper, after introducing RK4, define absolute stability using the scalar test equation
  `y' = lambda y`.
- Use this to explain that numerical ODE solvers are judged not only by local truncation error but also by stability behavior as `h lambda` varies.
- Do not over-focus on linear multistep methods, since the project uses RK4. Use this page mainly to motivate the idea of stability regions.

### Page 2

Main content:

- Introduces Backward Differentiation Formulae (BDF) methods as implicit linear multistep methods.
- Notes BDF1 is implicit Euler and is A-stable.
- Lists BDF2 through BDF6 and emphasizes that their absolute stability regions include the negative real axis.
- States that BDF methods with `k > 6` are zero-unstable.
- Begins the transition to Runge-Kutta absolute stability:
  - Apply a Runge-Kutta method to `y' = lambda y`.
  - Require `y_n -> 0` as `n -> infinity` with `h lambda` fixed.
  - The set of stable `h lambda` values is the RK stability region.
- Says classical Runge-Kutta methods are explicit and unsuitable for stiff systems.

Paper use:

- This page supports a short "RK4 is explicit and nonstiff-oriented" statement.
- In our project, the classical Lotka-Volterra predator-prey system is usually nonstiff for moderate parameters, so RK4 is a reasonable method.
- If we choose aggressive parameters or very long integration windows, we should acknowledge that step-size sensitivity and stability restrictions become visible.

### Page 3

Main content:

- Shows BDF stability regions for BDF1 through BDF6.
- The stability region for each BDF method contains the whole negative real axis.

Paper use:

- This is mostly comparative background.
- It can be mentioned in one sentence: implicit methods such as BDF have much larger stability regions, but they are not the focus because the project studies an explicit RK method taught in numerical ODE courses.

### Page 4

Main content:

- Compares BDF4 and classical RK4 stability regions.
- BDF4 includes the whole negative real axis, while RK4 has a bounded stability region.
- Along the negative real axis, RK4's stability interval extends only to roughly `-2.8`.
- Explicit Runge-Kutta methods generally have bounded absolute stability regions.
- Motivates implicit Runge-Kutta methods for stiff systems.

Paper use:

- This is the most important Suli & Mayers page for our project.
- It gives the clean limitation of RK4: excellent accuracy for smooth nonstiff problems, but bounded stability.
- Suggested paper sentence:
  "Although RK4 is fourth-order accurate and efficient for nonstiff systems, its absolute stability region is bounded; in particular, along the negative real axis it does not extend past approximately `h lambda = -2.8`. Thus step size remains a meaningful numerical parameter."
- This can motivate a step-size experiment: compare `h = 0.1`, `0.05`, `0.01`, maybe `0.005`, and show how phase portraits and long-time behavior change.

### Page 5

Main content:

- Presents the general `s`-stage Runge-Kutta method:
  - `y_{n+1} = y_n + h sum_{i=1}^s b_i k_i`
  - `k_i = f(x_n + h c_i, y_n + h sum_{j=1}^s a_{ij} k_j)`
- Introduces the Butcher tableau with coefficients `A`, `b`, and `c`.
- Gives the classical four-stage RK4 tableau.
- Notes that classical RK4 is explicit because the matrix `A` is strictly lower triangular, so stages can be computed sequentially.
- Transitions to implicit Runge-Kutta methods.

Paper use:

- This page should anchor the numerical method section.
- For RK4, write the stage equations explicitly for a vector ODE `y' = f(t, y)`:
  - `k1 = f(t_n, y_n)`
  - `k2 = f(t_n + h/2, y_n + h k1/2)`
  - `k3 = f(t_n + h/2, y_n + h k2/2)`
  - `k4 = f(t_n + h, y_n + h k3)`
  - `y_{n+1} = y_n + h(k1 + 2k2 + 2k3 + k4)/6`
- Since Lotka-Volterra is a system, emphasize that `y_n = (x_n, z_n)^T` or `(prey_n, predator_n)^T`; each `k_i` is a vector.

### Page 6

Main content:

- Gives an example of a two-stage A-stable implicit Runge-Kutta method of order 4.
- Explains the computational cost of implicit RK:
  - For a system of `m` ODEs, an `s`-stage implicit RK method requires solving `s m` simultaneous equations at each step.
- States that general implicit RK methods are mainly used for stiff ODEs.
- Mentions diagonally implicit Runge-Kutta (DIRK) methods as a cheaper compromise.
- The notes section points to advanced ODE solver references and mentions adaptive step size as a practical issue.

Paper use:

- This helps justify why we use classical explicit RK4 rather than implicit RK:
  - Our target model is low-dimensional and nonstiff.
  - RK4 has low implementation cost.
  - Implicit methods are more appropriate for stiff systems but require nonlinear system solves.
- Also supports a possible "future work" sentence: adaptive step-size RK methods could improve long-time accuracy and efficiency.

## Source 2: Strogatz, Phase Plane / Lotka-Volterra Competition / Conservative Systems

Important note:

This PDF excerpt is not the standard predator-prey Lotka-Volterra section. It begins with a Lotka-Volterra competition model ("rabbits versus sheep") and then moves into conservative systems. It is still valuable because it teaches the phase-plane concepts we need: fixed points, linearization, stable/unstable nodes, saddles, basins of attraction, separatrices, conserved quantities, and centers.

### Page 1

Main content:

- Reviews hyperbolic fixed points.
- A fixed point is hyperbolic when all eigenvalues of the linearization have nonzero real parts.
- Hartman-Grobman theorem: near a hyperbolic fixed point, the nonlinear phase portrait is topologically equivalent to its linearization.
- Structural stability: a phase portrait is structurally stable if small perturbations do not change its topology.
- Centers are structurally fragile: small damping can turn a center into a spiral.
- Introduces a Lotka-Volterra competition model for rabbits and sheep competing for limited grass.
- Assumptions:
  - Each species grows logistically in absence of the other.
  - Encounters between species reduce growth rates.
  - Interactions occur at a rate proportional to the product of populations.

Paper use:

- Use the hyperbolic vs nonhyperbolic distinction carefully. The classical predator-prey coexistence equilibrium is typically a center in the ideal model, hence nonhyperbolic and delicate.
- This supports a nuanced discussion: numerical phase portraits may show closed or nearly closed orbits, but centers are delicate and long-time numerical drift can be important.

### Page 2

Main content:

- Gives the specific competition model:
  - `x' = x(3 - x - 2y)`
  - `y' = y(2 - x - y)`
  - `x(t)` is rabbits, `y(t)` is sheep, with `x, y >= 0`.
- Finds fixed points:
  - `(0,0)`
  - `(0,2)`
  - `(3,0)`
  - `(1,1)`
- Introduces the Jacobian matrix and begins classifying fixed points.
- At `(0,0)`, eigenvalues are positive, so the origin is an unstable node.

Paper use:

- This gives a clean template for our own Lotka-Volterra equilibrium analysis:
  1. Set both RHS equations equal to zero.
  2. Solve for fixed points.
  3. Compute the Jacobian.
  4. Use eigenvalues to classify local behavior.
- For predator-prey with
  - `x' = alpha x - beta x y`
  - `y' = delta x y - gamma y`
  fixed points are `(0,0)` and `(gamma/delta, alpha/beta)`.

### Page 3

Main content:

- Classifies the remaining competition-model fixed points.
- `(0,2)` is a stable node.
- `(3,0)` is a stable node.
- `(1,1)` is a saddle.
- Builds the phase portrait by combining local information.
- Notes that axes are invariant trajectories because the RHS vanishes appropriately when a population is zero.
- Introduces the stable manifold of the saddle as the trajectory separating different outcomes.

Paper use:

- Use this page as a model for explaining phase portraits.
- For our predator-prey paper, axes are also invariant: if prey or predator starts at zero, that population remains zero.
- If using the classical predator-prey model, the coexistence point is not a saddle but a center-like equilibrium surrounded by closed orbits in the ideal continuous system.
- This contrast can be useful:
  - Competition model: basins and extinction.
  - Predator-prey model: oscillatory coexistence.

### Page 4

Main content:

- Gives the biological interpretation of the competition model.
- Depending on initial condition, one species drives the other to extinction.
- Introduces competitive exclusion.
- Defines basin of attraction.
- Stable manifold of the saddle forms the basin boundary.
- The trajectories forming basin boundaries are called separatrices.

Paper use:

- Even if our paper is predator-prey rather than competition, "basin," "phase plane," and "separatrix" are useful vocabulary.
- For predator-prey, we should not claim competitive exclusion unless we explicitly analyze a competition model.
- Use this page to avoid vague biological descriptions. Phase-plane features should be tied to precise mathematical objects.

### Page 5

Main content:

- Introduces conservative systems through Newton's law.
- Defines potential energy `V(x)` by `F(x) = -dV/dx`.
- Shows that total energy
  `E = (1/2) m xdot^2 + V(x)`
  is constant along trajectories.
- Defines conserved quantity, constant of motion, or first integral.
- A system is conservative if it has a nontrivial conserved quantity.

Paper use:

- This page is highly relevant because the classical Lotka-Volterra predator-prey system has a conserved quantity of the form
  `H(x,y) = delta x - gamma ln x + beta y - alpha ln y`
  up to equivalent constants/sign conventions.
- RK4 does not exactly preserve this invariant over long time. Measuring drift in `H` is a strong numerical experiment.
- Suggested experiment:
  - Compute `H(x_n, y_n)` along the RK4 trajectory.
  - Plot `H(t) - H(0)` for multiple step sizes.
  - Use this as evidence of numerical preservation or drift.

### Page 6

Main content:

- Shows that conservative systems cannot have attracting fixed points.
- Begins a double-well potential example.
- Converts a second-order equation into a first-order system.
- Finds equilibria and classifies them using the Jacobian.
- The linearization predicts centers at some equilibria; the text warns that centers can be delicate, but energy conservation protects them here.
- The energy contours define the trajectories.

Paper use:

- This gives the key conceptual move for our paper:
  - Closed curves in phase portraits are often explained by conserved quantities.
  - If the ODE has a first integral, trajectories lie on level sets.
- For predator-prey, the coexistence equilibrium behaves like a nonlinear center. The nearby trajectories are closed because the continuous model has a conserved quantity.
- Numerically, RK4 approximates this behavior but can introduce slow drift.

### Page 7

Main content:

- Interprets closed energy contours as periodic solutions.
- Identifies saddle points, centers, homoclinic orbits, and large closed orbits.
- Explains physical interpretation: small closed orbits correspond to small oscillations around stable equilibria; large orbits correspond to larger-energy motion.

Paper use:

- This helps phrase Lotka-Volterra oscillations:
  - Closed phase-plane curves correspond to periodic predator-prey cycles.
  - Larger initial deviations from equilibrium lead to larger-amplitude cycles.
- For numerical results, compare time series and phase portraits:
  - Time series shows oscillations of prey and predator.
  - Phase portrait shows whether the trajectory closes or drifts.

### Page 8

Main content:

- Interprets the graph of the energy function above the phase plane.
- Local minima or maxima of the conserved quantity correspond to centers.
- Contours near the extremum are closed.
- Theorem 6.5.1: for a two-dimensional system with a conserved quantity, if an isolated fixed point is a local minimum of the conserved quantity, then nearby trajectories are closed.

Paper use:

- This is strong theoretical support for discussing nonlinear centers.
- In our paper, if we mention the Lotka-Volterra first integral, we can say the continuous model's closed orbits are tied to level sets of a conserved quantity.
- Be careful: for the standard predator-prey invariant, the coexistence equilibrium is often a local extremum depending on sign convention; phrase as "level sets surrounding the coexistence equilibrium" unless fully proving the theorem.

### Page 9

Main content:

- Completes the theorem discussion:
  - The result also works for local maxima by replacing `E` with `-E`.
  - The fixed point must be isolated.
- Introduces reversible systems and time-reversal symmetry for undamped mechanics.

Paper use:

- The isolated fixed point condition is a useful mathematical caution.
- Reversibility is less central for our final project unless we include a broader discussion of conservative-like phase-plane behavior.
- The key idea remains: qualitative ODE structure matters, and numerical methods should be evaluated partly by whether they respect that structure.

## Proposed Paper Structure Using These Sources

1. Introduction
   - Introduce predator-prey dynamics as a two-dimensional ODE system.
   - State that the project studies RK4 simulation and qualitative phase-plane preservation.

2. Mathematical Model
   - Define the Lotka-Volterra predator-prey system:
     `x' = alpha x - beta x y`,
     `y' = delta x y - gamma y`.
   - Explain variable meanings and parameter meanings.
   - Derive fixed points `(0,0)` and `(gamma/delta, alpha/beta)`.
   - Compute the Jacobian and classify the coexistence equilibrium.
   - Discuss the first integral / conserved quantity.

3. Numerical Method
   - Present classical RK4 as a four-stage explicit Runge-Kutta method.
   - Explain vector-valued stages.
   - State fourth-order accuracy.
   - Mention bounded absolute stability region and step-size restrictions.

4. Numerical Experiments
   - Time series plots for prey and predator.
   - Phase portrait.
   - Step-size comparison.
   - Conservation-drift plot for the Lotka-Volterra invariant.
   - Optional comparison with forward Euler to show qualitative failure at larger step sizes.

5. Discussion
   - RK4 gives accurate, smooth oscillations for sufficiently small `h`.
   - Larger `h` can distort phase portraits and introduce invariant drift.
   - The experiment illustrates the connection between numerical accuracy and qualitative dynamics.

6. Conclusion
   - Summarize what RK4 captures well.
   - State limitations and possible extensions: adaptive RK, symplectic/geometric methods, implicit methods for stiff variants.

## Implementation Checklist

- Use parameters from the GitHub demo as a first baseline:
  - `alpha = 1.1`
  - `beta = 0.4`
  - `gamma = 0.4`
  - `delta = 0.1`
  - `x0 = 20`, `y0 = 5`
  - `T = 70`
- Try step sizes:
  - `h = 0.1`
  - `h = 0.05`
  - `h = 0.01`
  - `h = 0.005`
- Generate figures:
  - `x(t)` and `y(t)` on same time axis.
  - Phase portrait `y` vs `x`.
  - Phase portrait overlay for several `h`.
  - Invariant drift `H(t) - H(0)`.
  - Optional Euler vs RK4 comparison.

## Writing Rules for Using These Sources

- Do not present Strogatz's rabbits-sheep model as the same as the predator-prey model. It is a competition model, useful for phase-plane methods.
- Do cite Strogatz-style concepts:
  - phase portraits,
  - fixed points,
  - Jacobian classification,
  - basin boundaries / separatrices,
  - conserved quantities,
  - centers and closed orbits.
- Do cite Suli & Mayers-style concepts:
  - Runge-Kutta method formulation,
  - Butcher tableau,
  - explicit vs implicit RK,
  - absolute stability region,
  - RK4 bounded stability region,
  - implicit methods for stiff systems.
- Keep claims numerical:
  - If the code shows invariant drift, describe the observed drift.
  - If smaller `h` improves behavior, connect it to RK4's high order and step-size sensitivity.
  - Avoid unsupported biological claims beyond the model assumptions.

