%% PROVA 1 - QUESTAO 2 : Polinomio de Taylor de sen(x) (ordem 9)
% -------------------------------------------------------------------------
% ENUNCIADO:
%   A serie de Taylor de uma funcao em torno de "a" e:
%        f(x) = soma_{n=0..inf} [ f^(n)(a)/n! * (x-a)^n ]
%   Calcular o polinomio de ordem 9 que aproxima g(x) = sen(x) em a = 0
%   (serie de Maclaurin, pois a = 0).
%
% METODO / IDEIA:
%   As derivadas de sen(x) em x = 0 seguem o ciclo:
%        sen(0)=0 , cos(0)=1 , -sen(0)=0 , -cos(0)=-1 , ...  (periodo 4)
%   Logo SO sobrevivem os termos de potencia IMPAR, com sinais alternados:
%        P9(x) = x - x^3/3! + x^5/5! - x^7/7! + x^9/9!
%
%   Cada coeficiente e (-1)^k / (2k+1)!  para o termo x^(2k+1).
% -------------------------------------------------------------------------
clear; clc;

% --- Construcao simbolica do polinomio (didatico) -------------------------
syms x
P9 = x - x^3/factorial(3) + x^5/factorial(5) ...
       - x^7/factorial(7) + x^9/factorial(9);
disp('Polinomio de Taylor de ordem 9 de sen(x):');
pretty(P9)
% Conferencia automatica pela definicao da serie:
P9_auto = taylor(sin(x), x, 0, 'Order', 10);   % "Order",10 => termos ate x^9
fprintf('Conferencia (taylor): '); disp(P9_auto)

% --- Coeficientes numericos do polinomio (em potencias crescentes) --------
% c1*x + c3*x^3 + c5*x^5 + c7*x^7 + c9*x^9
fprintf('1/3! = %.6g   1/5! = %.6g   1/7! = %.6g   1/9! = %.6g\n', ...
        1/factorial(3), 1/factorial(5), 1/factorial(7), 1/factorial(9));

% --- Avaliacao numerica e comparacao com sen(x) ---------------------------
P9f = matlabFunction(P9);            % vira funcao numerica
xx  = linspace(-pi, pi, 400);
figure;
plot(xx, sin(xx), 'k-', 'LineWidth',1.2); hold on;
plot(xx, P9f(xx), 'r--', 'LineWidth',1.2);
grid on; xlabel('x'); ylabel('y');
title('Q2 - Taylor ordem 9 de sen(x)');
legend('sen(x)','P_9(x)','Location','best'); ylim([-1.5 1.5]);

% Exemplo de uso: aproximacao de sen(1)
fprintf('P9(1) = %.8f  |  sen(1) = %.8f  |  erro = %.2e\n', ...
        P9f(1), sin(1), abs(P9f(1)-sin(1)));
