# Prova 2 — Cálculo Numérico (resoluções em MATLAB)

Cada arquivo `.m` resolve uma questão e traz, no cabeçalho, a explicação do
método usado. Rode no MATLAB/Octave (`>> q1_newton_sistema`, etc.).

| Arq. | Questão | Método | Resultado esperado |
|------|---------|--------|--------------------|
| [q1_newton_sistema.m](q1_newton_sistema.m) | Raízes complexas de z³−1 | **Newton para sistemas** (Jacobiana) | (x,y)≈(−0,5; −0,8660) ⇒ z = −½ − (√3/2)i |
| [q2_lagrange.m](q2_lagrange.m) | f(0,5)−f(−0,5) | **Interpolação de Lagrange** (P₃) | P₃=⅓x³−⁴⁄₃x+1; resultado = **−1,25** |
| [q3_minimos_quadrados.m](q3_minimos_quadrados.m) | Aproximar f(0,3) | **Mínimos Quadrados** (grau 2, via gráfico) | f(0,3) ≈ **−1,28476** |
| [q4_simpson_normal.m](q4_simpson_normal.m) | P(−1<X<1) da normal | **Regra 1/3 de Simpson** (h=0,1) | P ≈ **0,68269** |
| [q5_rk4.m](q5_rk4.m) | Modificar p/ RK4 | **Runge-Kutta de 4ª ordem** | f(0,5) ≈ **0,70381** |

## Resumo dos métodos

- **Newton para sistemas:** generaliza o Newton escalar com a **matriz
  Jacobiana** J. A cada passo resolve `J·δ = −F` e atualiza `X←X+δ`. Parada
  por erro relativo `‖δ‖/‖X‖ < ε`. Aqui o sistema vem de `z=x+yi` em `z³=1`.
- **Lagrange:** ver Prova 1 — polinômio interpolador exato por n+1 pontos.
- **Mínimos Quadrados:** acha coeficientes que **minimizam** a soma dos
  quadrados dos resíduos, resolvendo o **sistema normal** `(MᵀM)a = Mᵀy`. O
  grau (2, parábola) é escolhido olhando o gráfico dos dados.
- **Simpson 1/3:** integração por parábolas; nº par de subintervalos (aqui 20).
- **Runge-Kutta 4ª ordem (RK4):** combina 4 inclinações (pesos 1-2-2-1) por
  passo, erro local O(h⁵) — bem mais preciso que RK2/Euler.
