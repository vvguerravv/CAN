%% PROVA 2 - QUESTAO 5 : Runge-Kutta de 4a ordem (RK4)
% -------------------------------------------------------------------------
% ENUNCIADO:
%   O codigo dado usa Runge-Kutta de 2a ordem (Euler Melhorado). Modifique-o
%   para usar Runge-Kutta de 4a ordem e calcule f(0,5).
%   EDO:  y' = -e^y + (x+1)^2 ,  y(0) = 1 ,  n = 4 ,  h = 1/4 = 0,25.
%
% METODO - Runge-Kutta de 4a ordem (RK4):
%   E o metodo de passo unico mais usado. A cada passo combina QUATRO
%   estimativas da inclinacao (inicio, dois no meio, fim) numa media
%   ponderada (pesos 1,2,2,1), atingindo erro local de ordem O(h^5):
%        K1 = f(xj,        yj)
%        K2 = f(xj + h/2,  yj + (h/2)*K1)
%        K3 = f(xj + h/2,  yj + (h/2)*K2)
%        K4 = f(xj + h,    yj + h*K3)
%        y_{j+1} = yj + (h/6)*(K1 + 2*K2 + 2*K3 + K4)
% -------------------------------------------------------------------------
clear all; clc;

n = 4;
h = (1/n);                 % h = 0,25
x = 0;
y = 1;
sol = y;

f = @(x,y) -exp(y) + (x+1)*(x+1);     % lado direito da EDO

for i = 1:n
    K1 = f(x,        y);
    K2 = f(x + h/2,  y + h*K1/2);     % >>> MODIFICACAO RK4 <<<
    K3 = f(x + h/2,  y + h*K2/2);     % >>> MODIFICACAO RK4 <<<
    K4 = f(x + h,    y + h*K3);       % >>> MODIFICACAO RK4 <<<
    y  = y + h/6*(K1 + 2*K2 + 2*K3 + K4);
    x  = x + h;
    sol = [sol, y];
end

dominio = 0:h:1;

% --- Tabela de valores gerados --------------------------------------------
fprintf('   x       y\n');
for i = 1:length(dominio)
    fprintf(' %.2f  %.6f\n', dominio(i), sol(i));
end
% Esperado:
%   0.00 1.000000 | 0.25 0.735122 | 0.50 0.703813 | 0.75 0.832241 | 1.00 1.068865
fprintf('\nf(0,5) ~= %.5f\n', sol(3));    % esperado ~ 0.70381

% --- Visualizacao ---------------------------------------------------------
figure;
plot(dominio, sol, 'r*-'); grid on;
xlabel('x'); ylabel('y');
title('Q5 - Runge-Kutta de 4a ordem');
