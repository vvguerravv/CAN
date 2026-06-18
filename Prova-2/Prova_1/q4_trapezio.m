%% PROVA 1 - QUESTAO 4 : Regra do Trapezio
% -------------------------------------------------------------------------
% ENUNCIADO:
%   Calcular  I = integral_0^1 [ x^2 / (x-2) ] dx
%   pela regra do trapezio para h = 0,1 ; 0,25 ; 0,5.
%
% METODO - Regra do Trapezio (composta):
%   Aproxima a area sob a curva por TRAPEZIOS (liga pontos consecutivos por
%   segmentos de reta). A formula composta e:
%        I = h * [ (f0 + fn)/2 + soma_{i=1..n-1} fi ]
%   Os extremos entram com peso 1/2 e os pontos interiores com peso 1.
%
%   Quanto MENOR o passo h, melhor a aproximacao (erro ~ O(h^2)).
% -------------------------------------------------------------------------
clear; clc;

f = @(x) x.^2 ./ (x - 2);     % integrando (cuidado: singularidade em x=2,
                              % fora do intervalo [0,1], entao ok)

% Valor exato para referencia: I = 5/2 - 4*ln(2)
I_exato = 5/2 - 4*log(2);

hs = [0.5 0.25 0.1];          % passos pedidos
fprintf('Valor exato de referencia: I = %.6f\n\n', I_exato);

for h = hs
    x = 0:h:1;                % malha
    y = f(x);
    % Trapezio composto:
    I = h * ( (y(1) + y(end))/2 + sum(y(2:end-1)) );
    fprintf('h = %.2f (n = %2d):  I ~= %.6f   | erro = %.2e\n', ...
            h, length(x)-1, I, abs(I - I_exato));
end

% Esperado (conforme resolucao):
%   h=0.50 -> -0.333333
%   h=0.25 -> -0.288095
%   h=0.10 -> -0.275086
% Conclusao: quanto menor h, mais proximo de I_exato = -0.272589.

% --- Visualizacao com h = 0.25 --------------------------------------------
h = 0.25; x = 0:h:1;
xx = linspace(0,1,200);
figure;
plot(xx, f(xx), 'b-', 'LineWidth',1.2); hold on;
area(x, f(x), 'FaceAlpha',0.2, 'FaceColor','r');   % trapezios
grid on; xlabel('x'); ylabel('f(x)');
title('Q4 - Regra do Trapezio (h = 0,25)');
legend('f(x) = x^2/(x-2)','trapezios','Location','best');
