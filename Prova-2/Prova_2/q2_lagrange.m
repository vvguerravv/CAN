%% PROVA 2 - QUESTAO 2 : Interpolacao de Lagrange P3
% -------------------------------------------------------------------------
% ENUNCIADO:
%   Dada a tabela (x,y) abaixo, fazer a interpolacao de Lagrange (P3, grau 3)
%   e calcular  f(0,5) - f(-0,5).
%        x: -2  -1   1   2
%        y:  1   2   0   1
%
% METODO - Interpolacao de Lagrange (ver tambem Prova_1/q1):
%   Com 4 pontos obtemos um polinomio unico de grau 3:
%        P3(x) = soma_i [ yi * Li(x) ] ,  Li(x) = prod_{j~=i} (x-xj)/(xi-xj)
%   O polinomio resultante e P3(x) = (1/3)x^3 - (4/3)x + 1.
% -------------------------------------------------------------------------
clear; clc;

x = [-2 -1 1 2];
y = [ 1  2 0 1];

% --- Avaliacao de P3 em pontos quaisquer via Lagrange ---------------------
P3 = @(t) lagrange_eval(x, y, t);

fa = P3(0.5);
fb = P3(-0.5);
fprintf('f(0,5)  = %.4f\n', fa);     % 0.375
fprintf('f(-0,5) = %.4f\n', fb);     % 1.625
fprintf('f(0,5) - f(-0,5) = %.4f\n', fa - fb);   % -1.25

% --- Coeficientes do polinomio (confere P3 = 1/3 x^3 - 4/3 x + 1) ---------
c = polyfit(x, y, 3);   % ajuste exato pois grau = n-1
fprintf('Coeficientes [x^3 x^2 x^1 x^0]: %s\n', mat2str(c, 4));

% --- Visualizacao ---------------------------------------------------------
xx = linspace(-2.5, 2.5, 300);
plot(x, y, 'ko','MarkerFaceColor','k'); hold on;
plot(xx, arrayfun(P3, xx), 'b-');
plot([0.5 -0.5], [fa fb], 'rp','MarkerSize',12,'MarkerFaceColor','r');
grid on; xlabel('x'); ylabel('y');
title('Q2 - Interpolacao de Lagrange P_3');
legend('pontos','P_3(x)','f(\pm0,5)','Location','best');

% --- Funcao auxiliar ------------------------------------------------------
function P = lagrange_eval(x, y, t)
    n = length(x); P = 0;
    for i = 1:n
        Li = 1;
        for j = 1:n
            if j ~= i, Li = Li*(t - x(j))/(x(i) - x(j)); end
        end
        P = P + y(i)*Li;
    end
end
