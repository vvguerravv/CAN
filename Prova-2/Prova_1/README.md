# Prova 1 — Cálculo Numérico (resoluções em MATLAB)

Cada arquivo `.m` resolve uma questão e traz, no cabeçalho, a explicação do
método usado. Rode no MATLAB/Octave (`>> q1_lagrange`, etc.).

| Arq. | Questão | Método | Resultado esperado |
|------|---------|--------|--------------------|
| [q1_lagrange.m](q1_lagrange.m) | Interpolar f(0,25) | **Interpolação de Lagrange** (grau 3, 4 pontos mais próximos) | f(0,25) ≈ **1,18918** |
| [q2_taylor.m](q2_taylor.m) | Polinômio de sen(x) | **Série de Taylor/Maclaurin** (ordem 9) | P₉ = x − x³/6 + x⁵/120 − x⁷/5040 + x⁹/362880 |
| [q3_simpson.m](q3_simpson.m) | Altura do foguete | **Regra 1/3 de Simpson** (integração de v(t)) | S ≈ **4173,33 pés** |
| [q4_trapezio.m](q4_trapezio.m) | ∫₀¹ x²/(x−2) dx | **Regra do Trapézio** (h = 0,5; 0,25; 0,1) | −0,3333 / −0,2881 / −0,2751 |
| [q5_euler_edo2.m](q5_euler_edo2.m) | y''=x, montar A e b | **Diferenças finitas centrais** (Euler) | diag(A)=−50, fora=25; y≈(−0,032;−0,056;−0,064;−0,048) |
| [q6_euler_modificado.m](q6_euler_modificado.m) | Modificar o código | **Euler Modificado** (RK2 ponto médio) | f(1) ≈ **1,28160** |

## Resumo dos métodos

- **Lagrange:** polinômio interpolador `P(x)=Σ yᵢ·Lᵢ(x)`, com `Lᵢ` valendo 1 em
  `xᵢ` e 0 nos demais nós. Grau n exige n+1 pontos.
- **Taylor:** aproxima a função por `Σ f⁽ⁿ⁾(a)/n!·(x−a)ⁿ`; para sen(x) em a=0
  só sobram potências ímpares com sinais alternados.
- **Simpson 1/3:** aproxima por parábolas; pesos 1-4-2-4-…-4-1; exige número
  **par** de subintervalos.
- **Trapézio:** liga pontos por retas; `I = h·[(f₀+fₙ)/2 + Σ internos]`;
  erro O(h²) (quanto menor h, melhor).
- **Diferenças finitas (Euler 2ª ordem):** `y''≈(yᵢ₋₁−2yᵢ+yᵢ₊₁)/h²`, gerando
  um sistema linear tridiagonal `A·y=b`.
- **Euler Modificado:** RK2 que usa a inclinação no **ponto médio**:
  `K2=f(x+h/2, y+h/2·K1)`, `y_{j+1}=yⱼ+h·K2`.
