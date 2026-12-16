% Exportado do Live Script ex_2_a.mlx

%% Projeto 2 - Exercício 2.a - Cálculo e Plotagem de I(t) para Diferentes α2
% Este Live Script calcula e plota o valor de I(t) no intervalo t ∈ [0, 1600]
% para diferentes valores de α2 (0.002, 0.004, 0.006, 0.008). O parâmetro α1 é fixo em 0.02.

% Parâmetros gerais do modelo e condições iniciais
k = 5;                   % Número de equações no sistema (S, E, I, Q, V)
n = 16000;               % Número de passos para uma boa precisão no intervalo [0, 1600]
a = 0;                   % Início do intervalo de tempo
b = 1600;                % Fim do intervalo de tempo
ya = [99000; 0; 1000; 0; 0]; % Condições iniciais

% Valores de α2 a serem analisados
alpha2_values = [0.002, 0.004, 0.006, 0.008];

% Inicializar uma matriz para armazenar os resultados de I(t) para cada α2
I_results = zeros(n + 1, length(alpha2_values));
t = linspace(a, b, n + 1); % Vetor de tempo para plotagem

%% Função Metodo - Método dos Trapézios para EDOs
% A função `Metodo` implementa o método dos trapézios (Heun) para resolver
% o sistema de EDOs.

function [Y, M] = Metodo(k, n, a, b, ya, f)
    tau = (b - a) / n; % Passo do intervalo
    Y = zeros(k, n + 1); % Inicializa a matriz de resultados
    M = zeros(1, k); % Inicializa o vetor dos valores máximos
    
    Y(:, 1) = ya; % Aplica as condições iniciais
    
    for j = 1:n
        t_j = a + (j - 1) * tau; % Tempo atual
        Y_prev = Y(:, j); % Valores anteriores
        
        % Estimativa inicial pelo método de Euler
        f_val = f(t_j, Y_prev);
        Y_euler = Y_prev + tau * f_val;
        
        % Aplica o método dos trapézios (Heun)
        t_j_next = t_j + tau;
        f_val_next = f(t_j_next, Y_euler);
        Y(:, j + 1) = Y_prev + (tau / 2) * (f_val + f_val_next);
    end
end

%% Função do Sistema de EDOs - f
% A função `f` recebe o valor de α2 como parâmetro para definir o sistema de equações diferenciais

function dy = f(t, y, alpha2)
    % Parâmetros do modelo
    M = 1; p = 0.1; mu = 0.00001; rho = 0.00002;
    theta = 0.005; omega = 0.05; gamma = 0.001;
    beta1 = 0.0000009; beta2 = 0.00000093;
    alpha1 = 0.02; % α1 fixo em 0.02
    
    % Variáveis do sistema
    S = y(1);
    E = y(2);
    I = y(3);
    Q = y(4);
    V = y(5);
    
    % Equações diferenciais
    dy = zeros(5, 1); % Inicializa o vetor de derivadas
    dy(1) = p * M - beta1 * S * E - beta2 * S * I - (rho + mu) * S;
    dy(2) = beta1 * S * E + beta2 * S * I - (omega + alpha1 + mu) * E;
    dy(3) = omega * E - (gamma + alpha2 + mu) * I;
    dy(4) = alpha1 * E + alpha2 * I - (theta + mu) * Q;
    dy(5) = (1 - p) * M + rho * S + gamma * I + theta * Q - mu * V;
end

%% Cálculo de I(t) para Cada Valor de α2
for idx = 1:length(alpha2_values)
    alpha2 = alpha2_values(idx);
    
    % Definir a função anônima para passar o valor de α2 fixo
    f_alpha2 = @(t, y) f(t, y, alpha2);
    
    % Executa o método para o passo τ
    [Y, ~] = Metodo(k, n, a, b, ya, f_alpha2);
    
    % Armazena os resultados de I(t) para o valor atual de α2
    I_results(:, idx) = Y(3, :); % Apenas a terceira linha (infectados I(t))
end

%% Plotagem de I(t) para Cada Valor de α2
figure;
for idx = 1:length(alpha2_values)
    plot(t, I_results(:, idx), 'DisplayName', ['α2 = ', num2str(alpha2_values(idx))]);
    hold on;
end
xlabel('Tempo');
ylabel('Número de Infectados I(t)');
legend show;
title('Evolução de I(t) para diferentes valores de α2');
grid on;
hold off;
