%% PROVA 2 - QUESTAO 1 : Metodo de Newton para SISTEMA nao linear
% -------------------------------------------------------------------------
% ENUNCIADO:
%   Queremos as raizes complexas de f(z) = z^3 - 1. Escrevendo z = x + y*i e
%   separando parte real e imaginaria, chega-se ao sistema nao linear:
%        f1(x,y) = 3*x^2*y - y^3        = 0
%        f2(x,y) = x^3 - 3*x*y^2 - 1     = 0
%   Resolver por Newton com (x0,y0) = (-1,-1) e erro relativo eps = 0,01.
%
% METODO - Newton para sistemas:
%   Generaliza o Newton escalar usando a matriz JACOBIANA J (derivadas
%   parciais). A cada iteracao resolvemos o sistema linear:
%        J(Xk) * delta = -F(Xk)        e atualizamos   X_{k+1} = Xk + delta
%   (equivalente a X_{k+1} = Xk - J\F).
%
%   Criterio de parada (erro relativo):  ||delta|| / ||X_{k+1}|| < eps
%
%   Jacobiana deste sistema:
%        J = [  6xy        3x^2 - 3y^2 ;
%               3x^2-3y^2   -6xy        ]
% -------------------------------------------------------------------------
clear; clc;

% --- Funcoes do sistema e Jacobiana ---------------------------------------
F = @(X) [ 3*X(1)^2*X(2) - X(2)^3 ;
           X(1)^3 - 3*X(1)*X(2)^2 - 1 ];

J = @(X) [ 6*X(1)*X(2),            3*X(1)^2 - 3*X(2)^2 ;
           3*X(1)^2 - 3*X(2)^2,   -6*X(1)*X(2) ];

% --- Inicializacao --------------------------------------------------------
X   = [-1; -1];
eps = 0.01;
kmax = 50;

fprintf(' k |    xk     |    yk     | erro relativo\n');
for k = 1:kmax
    delta = -J(X) \ F(X);          % resolve J*delta = -F
    Xnew  = X + delta;
    erro  = norm(delta) / norm(Xnew);   % erro relativo
    fprintf('%2d | %+.6f | %+.6f | %.5f\n', k, Xnew(1), Xnew(2), erro);
    X = Xnew;
    if erro < eps
        break;
    end
end

% --- Resultado ------------------------------------------------------------
fprintf('\nRaiz (x,y) ~= (%.4f, %.4f)\n', X(1), X(2));
fprintf('=> z = %.4f %+.4fi  (raiz complexa de z^3 = 1)\n', X(1), X(2));
% Esperado: (x,y) ~ (-0.5, -0.8660)  =>  z = -1/2 - (sqrt(3)/2) i
% Conferencia: a outra raiz complexa e o conjugado, e (x+yi)^3 deve dar 1.
z = X(1) + X(2)*1i;
fprintf('Conferencia: z^3 = %.4f %+.4fi (deve ser ~ 1)\n', real(z^3), imag(z^3));
