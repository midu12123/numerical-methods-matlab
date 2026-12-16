# Introduction to Computational Mathematics (MATLAB)

Projects for the **Introduction to Computational Mathematics** course of the BSc in Electronics Engineering at Instituto Superior Técnico (IST), 2024/2025. Group projects.

Both projects are implemented in MATLAB. Each folder has the main functions (`.m`) and the original Live Scripts (`.mlx`), plus a `.m` copy of each Live Script so the code can be read directly on GitHub.

---

## Project 1: Fixed-point iteration and Newton's method

<p align="center"><img src="imagens/pontos-fixos.png" width="420" alt="Plot of g(x) and its fixed points"></p>

- **[`ex_1.m`](projeto-1-ponto-fixo-newton/ex_1.m)**: iterates the sequence `x(n+1) = a·x(n)²·(1 − x(n))` and stops when two consecutive iterates differ by less than `ε`, detecting whether the sequence converges and to which limit.
- **[`ex_2.m`](projeto-1-ponto-fixo-newton/ex_2.m)**: generic **Newton's method**, given the function and its derivative, to find roots of functions (e.g. `6x²(1 − x) = 0.211`).

With `a = 6`, the function `g(x) = 6x²(1 − x)` has three fixed points: `x = 0`, `x ≈ 0.21133` and `x ≈ 0.78868`. The project studies which of them the iteration converges to, depending on the starting value.

---

## Project 2: SEIQV epidemic model with Heun's method

<p align="center"><img src="imagens/seiqv-evolucao.png" width="520" alt="Evolution of S, E, I, Q and V over time"></p>

Numerical solution of a system of 5 differential equations that splits the population into five groups: **S**usceptible, **E**xposed, **I**nfected, **Q**uarantined and **V**accinated.

- **[`Metodo.m`](projeto-2-modelo-seiqv/Metodo.m)**: **explicit trapezoidal method (Heun)** for systems of ODEs: an Euler step as a predictor, then a correction with the average of the slopes.
- **[`f.m`](projeto-2-modelo-seiqv/f.m)**: the SEIQV model equations and parameters.

What each exercise does:

| Exercise | What it does |
|---|---|
| 1.a | Evolution of the 5 groups for `t ∈ [0, 1000]` (plot above) |
| 1.b | Simulation up to `t = 200 000`: `S ≈ 3324.9` and `V ≈ 96675`, very close to the analytical infection-free equilibrium (`S = 3333.3`, `V = 96666.7`) |
| 1.c | Convergence study: halving the step divides the error by about 4, confirming the method is **second order** |
| 2.a and 2.b | Effect of the quarantine rate of infected people, `α2`: the higher `α2`, the lower the infection peak |

<p align="center"><img src="imagens/infetados-alpha2.png" width="460" alt="I(t) for different values of alpha2"></p>

## How to run

Open the project folder in MATLAB and run the Live Scripts (`.mlx`) in `live-scripts/`.
