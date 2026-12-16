% Exportado do Live Script ex_1.mlx

%% Inicialização de variáveis

a = 6;               % Parâmetro a
x0 = 0.2;            % Valor inicial x0
epsilon = 1e-10;     % Precisão (epsilon)
nmax = 20;           % Número máximo de iterações

[xn, limite] = ex_1(a, x0, epsilon, nmax);  % Chama a função ex_1
disp('Sequência x_n:');                     % Exibe o texto
disp(xn);                                   % Exibe a sequência x_n

function [xn, limite] = ex_1(a, x0, epsilon, nmax)
    xn = zeros(1, nmax+1); % Armazenar a sequência
    xn(1) = x0;            % Condição inicial
    limite = NaN;          % Variável para o limite da sequência

    for n = 1:nmax
        % Cálculo de xn+1 usando a fórmula 
        xn(n+1) = a * xn(n)^2 * (1 - xn(n));

        % Verificar a condição de convergência
        if abs(xn(n+1) - xn(n)) < epsilon
            limite = xn(n+1);  % A sequência convergiu
            xn = xn(1:n+1);    % Sequência até o ponto de convergência
            fprintf('Limite encontrado com precisão requerida: %.10f\n', limite);
            return;
        end
    end

    % Se o loop terminar sem encontrar o limite
    fprintf('Não foi detectado limite com a precisão exigida.\n');
end
