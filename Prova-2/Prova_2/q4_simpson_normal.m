%% PROVA 2 - QUESTAO 4 : Curva Normal por Simpson
% -------------------------------------------------------------------------
% ENUNCIADO:
%   A curva normal padrao (media mu=0, desvio sigma=1) e:
%        f(x) = 1/(sigma*sqrt(2*pi)) * exp( -1/2 * ((x-mu)/sigma)^2 )
%   Calcular a probabilidade P(-1 < X < 1) = integral_{-1}^{1} f(x) dx,
%   usando h = 0,1 e a regra 1/3 de Simpson.
%
% METODO - Regra 1/3 de Simpson (ver tambem Prova_1/q3):
%   Aproxima por parabolas; exige numero PAR de subintervalos.
%   Intervalo [-1,1] com h=0,1 -> 20 subintervalos (par) -> 21 pontos. OK.
%        I = h/3 * [ f0 + fn + 4*(impares) + 2*(pares interiores) ]
%
%   O resultado deve ficar em ~0,68269 (regra dos "68% dentro de +-1 sigma").
% -------------------------------------------------------------------------
clear; clc;

mu = 0; sigma = 1;
f = @(x) 1/(sigma*sqrt(2*pi)) * exp(-0.5*((x-mu)/sigma).^2);

a = -1; b = 1; h = 0.1;
x = a:h:b;
y = f(x);
n = length(x) - 1;            % subintervalos = 20

if mod(n,2) ~= 0
    error('Simpson 1/3 exige numero PAR de subintervalos.');
end

% --- Regra 1/3 de Simpson composta ----------------------------------------
soma_impares = sum( y(2:2:end-1) );   % pontos 1,3,...,19  (peso 4)
soma_pares   = sum( y(3:2:end-2) );   % pontos 2,4,...,18  (peso 2)
P = (h/3) * ( y(1) + y(end) + 4*soma_impares + 2*soma_pares );

fprintf('P(-1 < X < 1) ~= %.5f\n', P);    % esperado ~ 0.68269
fprintf('(regra dos ~68%% dentro de +-1 sigma)\n');

% Conferencia analitica via funcao erro:
P_exato = erf(1/sqrt(2));
fprintf('Valor de referencia (erf): %.5f  | erro = %.2e\n', P_exato, abs(P-P_exato));

% --- Visualizacao ---------------------------------------------------------
xx = linspace(-3,3,400);
figure;
plot(xx, f(xx), 'b-','LineWidth',1.2); hold on;
area(x, y, 'FaceAlpha',0.25, 'FaceColor','r');
grid on; xlabel('x'); ylabel('f(x)');
title(sprintf('Q4 - Normal padrao  |  P(-1<X<1) = %.5f', P));
legend('N(0,1)','area integrada','Location','best');
