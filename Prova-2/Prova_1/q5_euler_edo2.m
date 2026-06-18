%% PROVA 1 - QUESTAO 5 : Discretizacao de EDO de 2a ordem (diferencas finitas)
% -------------------------------------------------------------------------
% ENUNCIADO:
%   Discretizar a EDO  y''(x) = x  em (0,1), com y(0)=0 e y(1)=0, h = 0,2.
%   Apresentar a matriz A e o vetor b do sistema linear A*y = b.
%
% METODO - Diferencas Finitas Centrais (Euler atrasado + adiantado):
%   A segunda derivada e aproximada pela diferenca central de 2a ordem:
%
%        y''(xi) ~= [ y(i-1) - 2*y(i) + y(i+1) ] / h^2
%
%   (essa formula vem de combinar a diferenca adiantada e a atrasada).
%   Aplicando em cada no INTERIOR e igualando a x(i), obtemos uma equacao
%   por no. As condicoes de contorno y0 = y5 = 0 eliminam esses termos.
%
%   Malha: x = 0, 0.2, 0.4, 0.6, 0.8, 1.0  -> nos interiores x1..x4.
%   Sistema 4x4: A tridiagonal com (-2) na diagonal e (1) fora, dividida
%   por h^2. Como 1/h^2 = 1/0.04 = 25, a diagonal vira -50 e as vizinhas 25.
% -------------------------------------------------------------------------
clear; clc;

h  = 0.2;
x  = 0:h:1;                 % malha completa
xi = x(2:end-1);            % nos interiores: 0.2 0.4 0.6 0.8
N  = length(xi);            % N = 4 incognitas

% --- Montagem da matriz A (tridiagonal) -----------------------------------
% Estrutura base (-2,1) e depois dividimos por h^2.
A = zeros(N);
for i = 1:N
    A(i,i) = -2;
    if i > 1, A(i,i-1) = 1; end
    if i < N, A(i,i+1) = 1; end
end
A = A / h^2;                % multiplica por 1/h^2 = 25

% --- Vetor independente b -------------------------------------------------
% b(i) = x(i)  (lado direito da EDO y'' = x). Contorno = 0 nao adiciona nada.
b = xi(:);                  % [0.2; 0.4; 0.6; 0.8]

% --- Resultados ----------------------------------------------------------
disp('Matriz A = (1/h^2)*tridiag(1,-2,1):'); disp(A);
disp('Vetor b:'); disp(b);

% --- Solucao do sistema (opcional, conforme resolucao) --------------------
y_int = A \ b;
fprintf('Solucao nos nos interiores (y1..y4):\n');
disp(y_int.');                  % esperado ~ [-0.032 -0.056 -0.064 -0.048]

% Solucao completa com contorno e comparacao com a exata
% y'' = x -> y = x^3/6 + C1*x + C2 ; y(0)=0 => C2=0 ; y(1)=0 => C1=-1/6
y_full = [0; y_int; 0];
y_exata = @(t) t.^3/6 - t/6;
figure;
plot(x, y_full, 'ro-','MarkerFaceColor','r'); hold on;
plot(x, y_exata(x), 'k--');
grid on; xlabel('x'); ylabel('y');
title('Q5 - EDO y'''' = x por diferencas finitas');
legend('numerica','exata','Location','best');
