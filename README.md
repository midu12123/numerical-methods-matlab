# Introdução à Matemática Computacional (MATLAB)

Projetos da unidade curricular **Introdução à Matemática Computacional**, da Licenciatura em Engenharia Eletrónica (LEE) do Instituto Superior Técnico, em 2024/2025. Projetos de grupo.

Os dois projetos estão implementados em MATLAB. Cada pasta tem as funções principais (`.m`) e os Live Scripts originais (`.mlx`), com uma cópia em `.m` para se poder ler o código diretamente no GitHub.

---

## Projeto 1: Iteração de ponto fixo e método de Newton

<p align="center"><img src="imagens/pontos-fixos.png" width="420" alt="Gráfico de g(x) e dos pontos fixos"></p>

- **[`ex_1.m`](projeto-1-ponto-fixo-newton/ex_1.m)**: itera a sucessão `x(n+1) = a·x(n)²·(1 − x(n))` e para quando duas iterações consecutivas diferem menos do que `ε`. Assim deteta se a sucessão converge e para que limite.
- **[`ex_2.m`](projeto-1-ponto-fixo-newton/ex_2.m)**: **método de Newton** genérico, que recebe a função e a derivada, para encontrar zeros de funções (por exemplo, `6x²(1 − x) = 0.211`).

Com `a = 6`, a função `g(x) = 6x²(1 − x)` tem três pontos fixos: `x = 0`, `x ≈ 0.21133` e `x ≈ 0.78868`. O projeto estuda para qual deles a iteração converge, conforme o valor inicial.

---

## Projeto 2: Modelo epidemiológico SEIQV com o método de Heun

<p align="center"><img src="imagens/seiqv-evolucao.png" width="520" alt="Evolução de S, E, I, Q e V ao longo do tempo"></p>

Resolução numérica de um sistema de 5 equações diferenciais que divide a população em cinco grupos: **S**uscetíveis, **E**xpostos, **I**nfetados, **Q**uarentena e **V**acinados.

- **[`Metodo.m`](projeto-2-modelo-seiqv/Metodo.m)**: **método dos trapézios explícito (Heun)** para sistemas de EDOs. Faz um passo de Euler como previsão e depois corrige com a média dos declives.
- **[`f.m`](projeto-2-modelo-seiqv/f.m)**: as equações do modelo SEIQV e os seus parâmetros.

O que cada exercício faz:

| Exercício | O que faz |
|---|---|
| 1.a | Evolução dos 5 grupos para `t ∈ [0, 1000]` (gráfico acima) |
| 1.b | Simulação até `t = 200 000`. Obtém-se `S ≈ 3324.9` e `V ≈ 96675`, valores muito próximos do equilíbrio sem infeção calculado analiticamente (`S = 3333.3`, `V = 96666.7`) |
| 1.c | Estudo da convergência: reduzir o passo para metade divide o erro por cerca de 4, o que confirma que o método é de **2.ª ordem** |
| 2.a e 2.b | Efeito da taxa de quarentena dos infetados, `α2`: quanto maior `α2`, mais baixo é o pico de infetados |

<p align="center"><img src="imagens/infetados-alpha2.png" width="460" alt="I(t) para diferentes valores de alfa2"></p>

## Como correr

Abre a pasta do projeto no MATLAB e corre os Live Scripts (`.mlx`) que estão em `live-scripts/`.
