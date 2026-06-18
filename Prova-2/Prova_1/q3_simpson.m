%% PROVA 1 - QUESTAO 3 : Regra 1/3 de Simpson (altura do foguete)
% -------------------------------------------------------------------------
% ENUNCIADO:
%   A velocidade v(t) de um foguete foi tabelada de t=0 ate t=20 s, com
%   passo h = 2 s. A altura apos 20 s e a integral da velocidade:
%        S = integral_0^20 v(t) dt
%
% METODO - Regra 1/3 de Simpson (composta):
%   Aproxima a funcao por PARABOLAS a cada par de subintervalos. Exige um
%   numero PAR de subintervalos (=> numero IMPAR de pontos). Aqui temos
%   11 pontos => 10 subintervalos (par), entao Simpson 1/3 se aplica.
%
%        S = h/3 * [ f0 + fn + 4*(soma dos indices IMPARES)
%                              + 2*(soma dos indices PARES interiores) ]
%
%   "Impares/pares" referem-se a posicao do ponto na malha (1,2,3,...),
%   contando a partir de 0. Os extremos f0 e fn entram com peso 1.
% -------------------------------------------------------------------------
clear; clc;

% --- Dados tabelados ------------------------------------------------------
t = 0:2:20;                                  % h = 2 s
v = [0.0 16.8 42.4 76.8 120.0 172.0 232.8 302.4 380.8 468.0 564.0];
h = t(2) - t(1);
n = length(v) - 1;                            % numero de subintervalos = 10

% --- Verificacao: Simpson exige n par -------------------------------------
if mod(n,2) ~= 0
    error('Simpson 1/3 exige numero PAR de subintervalos.');
end

% --- Somas com pesos 4 (impares) e 2 (pares interiores) -------------------
% Indice MATLAB i=1 corresponde ao ponto 0. Ponto "impar" (1,3,5,..) -> i par.
soma_impares = sum( v(2:2:end-1) );   % pontos 1,3,5,7,9   (peso 4)
soma_pares   = sum( v(3:2:end-2) );   % pontos 2,4,6,8     (peso 2)

S = (h/3) * ( v(1) + v(end) + 4*soma_impares + 2*soma_pares );

% --- Resultados -----------------------------------------------------------
fprintf('Soma dos pontos impares (peso 4): %.1f\n', soma_impares);  % 1036.0
fprintf('Soma dos pontos pares   (peso 2): %.1f\n', soma_pares);    %  776.0
fprintf('Altura apos 20 s: S ~= %.2f pes\n', S);                    % 4173.33

% --- Visualizacao ---------------------------------------------------------
plot(t, v, 'o-','MarkerFaceColor','b'); grid on;
xlabel('t (s)'); ylabel('v (pes/s)');
title(sprintf('Q3 - Simpson 1/3  |  S = %.2f pes', S));
