%% PROVA 1 - QUESTAO 1 : Interpolacao de Lagrange (ordem 3)
% -------------------------------------------------------------------------
% ENUNCIADO:
%   Dada a tabela de pontos (x, f(x)), calcular f(0,25) usando um polinomio
%   interpolador de grau 3 (Lagrange).
%
% IDEIA:
%   Um polinomio de grau 3 precisa de 4 pontos. Escolhemos os 4 pontos mais
%   PROXIMOS de x = 0,25 para minimizar o erro de interpolacao. O ponto 0,25
%   fica entre 0,2 e 0,3, entao usamos x = 0,1 ; 0,2 ; 0,3 ; 0,4.
%
%   O polinomio de Lagrange e:
%        P3(x) = soma_i [ yi * Li(x) ]
%   onde a base de Lagrange Li(x) = produto_{j~=i} (x - xj)/(xi - xj)
%   vale 1 em x = xi e 0 nos demais nos.
% -------------------------------------------------------------------------
clear; clc;

% --- Tabela completa do enunciado ----------------------------------------
xt = [0    0.1    0.2    0.3    0.4    0.5    0.6];
ft = [1.0000 1.0718 1.1487 1.2311 1.3195 1.4142 1.5157];

xp = 0.25;   % ponto onde queremos avaliar

% --- Selecao dos 4 pontos mais proximos de xp -----------------------------
% (poderia ser feito manualmente; aqui escolhemos os indices 2..5 = 0,1..0,4)
x = xt(2:5);          % [0.1 0.2 0.3 0.4]
y = ft(2:5);          % [1.0718 1.1487 1.2311 1.3195]
n = length(x);        % grau = n-1 = 3

% --- Calculo do polinomio de Lagrange em xp -------------------------------
P = 0;
L = zeros(1,n);       % guardamos cada Li(xp) para conferir com a resolucao
for i = 1:n
    Li = 1;
    for j = 1:n
        if j ~= i
            Li = Li * (xp - x(j)) / (x(i) - x(j));
        end
    end
    L(i) = Li;
    P = P + y(i)*Li;
end

% --- Resultados -----------------------------------------------------------
fprintf('Bases de Lagrange em x = %.2f:\n', xp);
fprintf('  L0 = %+.4f  L1 = %+.4f  L2 = %+.4f  L3 = %+.4f\n', L);
fprintf('f(%.2f) ~= %.5f\n', xp, P);   % esperado: 1.18918

% --- Visualizacao (curva interpolada) -------------------------------------
xx = linspace(min(x), max(x), 200);
yy = arrayfun(@(t) lagrange_eval(x, y, t), xx);
plot(x, y, 'ko', 'MarkerFaceColor','k'); hold on;
plot(xx, yy, 'b-');
plot(xp, P, 'rp', 'MarkerSize',12, 'MarkerFaceColor','r');
grid on; xlabel('x'); ylabel('f(x)');
title('Q1 - Interpolacao de Lagrange (grau 3)');
legend('pontos','P_3(x)','f(0,25)','Location','best');

% --- Funcao auxiliar para avaliar Lagrange em um ponto qualquer -----------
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
