%% PROVA 2 - QUESTAO 3 : Metodo dos Minimos Quadrados
% -------------------------------------------------------------------------
% ENUNCIADO:
%   Ajustar a tabela (x, f(x)) por minimos quadrados e estimar f(0,3).
%   OBS do enunciado: fazer o grafico para decidir o grau do polinomio.
%
% METODO - Minimos Quadrados (ajuste polinomial):
%   Procuramos os coeficientes a0,a1,...,am que MINIMIZAM a soma dos
%   quadrados dos residuos  sum( (f(xi) - P(xi))^2 ).
%   Isso leva ao SISTEMA NORMAL  (M'M) a = M'y, onde M e a matriz de
%   Vandermonde. Para grau 2 (parabola), o sistema normal e:
%
%     [  n      Sx     Sx2  ] [a0]   [ Sy   ]
%     [  Sx     Sx2    Sx3  ] [a1] = [ Sxy  ]
%     [  Sx2    Sx3    Sx4  ] [a2]   [ Sx2y ]
%
%   Pelo grafico os dados tem forma de PARABOLA => escolhemos grau 2.
% -------------------------------------------------------------------------
clear; clc;

x = [-0.950 -0.650 -0.350 -0.050 0.250 0.550 0.850 1.150 1.450];
f = [-2.5693 -2.0106 -1.6086 -1.4191 -1.3293 -1.3273 -1.4820 -1.8511 -2.3839];
n = length(x);

% --- 1) Inspecao grafica para escolher o grau -----------------------------
figure;
plot(x, f, 'ko','MarkerFaceColor','k'); grid on; hold on;
xlabel('x'); ylabel('f(x)');
title('Q3 - dados (formato de parabola => grau 2)');

% --- 2) Montagem do sistema normal para grau 2 ----------------------------
Sx   = sum(x);     Sx2 = sum(x.^2);  Sx3 = sum(x.^3);  Sx4 = sum(x.^4);
Sy   = sum(f);     Sxy = sum(x.*f);  Sx2y = sum(x.^2.*f);

A = [ n    Sx   Sx2 ;
      Sx   Sx2  Sx3 ;
      Sx2  Sx3  Sx4 ];
b = [ Sy ; Sxy ; Sx2y ];

a = A \ b;          % [a0; a1; a2]
fprintf('Coeficientes: a0=%.5f  a1=%.5f  a2=%.5f\n', a(1), a(2), a(3));
% esperado: a0=-1.35971  a1=0.49413  a2=-0.81436

% --- 3) Avaliacao em x = 0,3 ----------------------------------------------
P = @(t) a(1) + a(2)*t + a(3)*t.^2;
fprintf('f(0,3) ~= %.5f\n', P(0.3));     % esperado ~ -1.28476

% --- Curva ajustada sobre os dados ----------------------------------------
xx = linspace(min(x), max(x), 300);
plot(xx, P(xx), 'b-', 'LineWidth',1.2);
plot(0.3, P(0.3), 'rp','MarkerSize',12,'MarkerFaceColor','r');
legend('dados','ajuste grau 2','f(0,3)','Location','best');

% (Conferencia: polyfit(x,f,2) deve dar os mesmos coeficientes em ordem
%  decrescente -> [a2 a1 a0].)
