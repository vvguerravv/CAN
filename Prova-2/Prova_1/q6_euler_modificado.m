%% PROVA 1 - QUESTAO 6 : Euler Modificado (Runge-Kutta de 2a ordem)
% -------------------------------------------------------------------------
% ENUNCIADO:
%   O codigo dado usa o EULER MELHORADO (regra do trapezio):
%        K1 = f(xj, yj)
%        K2 = f(xj + h, yj + h*K1)
%        y_{j+1} = yj + (h/2)*(K1 + K2)
%   Modifique o codigo para usar o EULER MODIFICADO (ponto medio) e calcule
%   f(1) gerado.
%
% METODO - Euler Modificado / Ponto Medio:
%   Em vez de fazer a media das inclinacoes nos extremos, ele avalia a
%   inclinacao no MEIO do passo e usa essa unica inclinacao no passo todo:
%        K1 = f(xj, yj)                         (inclinacao no inicio)
%        K2 = f(xj + h/2, yj + (h/2)*K1)        (inclinacao no ponto medio)
%        y_{j+1} = yj + h*K2
%
%   Aqui  f(x,y) = y - x^2 + 1 ,  y0 = 0 , n = 4 , h = 1/4 = 0,25.
%   (EDO de teste classica; solucao exata y = -e^x + (x+1)^2 ... ver abaixo)
% -------------------------------------------------------------------------
clear all; clc;

n = 4;
h = (1/n);                       % h = 0,25
dominio = 0:h:1;
exata = -exp(dominio) + (dominio+1).^2;   % apenas para comparar

f = @(x,y) y - x.^2 + 1;         % lado direito da EDO

x = 0;
y = 0;
sol = y;

fprintf(' j |  xj   |    yj     |    K1     |    K2\n');
for i = 1:n
    K1 = f(x, y);                        % inclinacao no inicio
    K2 = f(x + h/2, y + (h/2)*K1);       % >>> MODIFICACAO: ponto medio <<<
    fprintf('%2d | %.2f | %.5f | %.5f | %.5f\n', i-1, x, y, K1, K2);
    y  = y + h*K2;                       % >>> MODIFICACAO: passo com K2 <<<
    x  = x + h;
    sol = [sol, y];
end
fprintf('%2d | %.2f | %.5f |\n', n, x, y);

fprintf('\nf(1) ~= %.5f\n', y);          % esperado ~ 1.28160

% --- Visualizacao ---------------------------------------------------------
figure;
plot(dominio, sol, 'r*', dominio, exata, 'b-'); grid on;
xlabel('x'); ylabel('y');
title('Q6 - Euler Modificado vs solucao exata');
legend('Euler Modificado','exata','Location','best');
