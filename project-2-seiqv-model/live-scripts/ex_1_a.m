% Exportado do Live Script ex_1_a.mlx

%% Projeto 2 - Exercício 1.a
% Este Live Script resolve o sistema de equações diferenciais para o modelo 
% SEIQV usando o método dos trapézios (Heun). O objetivo é obter os gráficos 
% das variáveis S, E, I, Q e V no intervalo de tempo t ∈ [0, 1000].

% Parâmetros do modelo e condições iniciais
k = 5;                 % Número de equações no sistema (S, E, I, Q, V)
n = 10000;             % Número de passos
a = 0;                 % Início do intervalo de tempo
b = 1000;              % Fim do intervalo de tempo
ya = [99000; 0; 1000; 0; 0]; % Condições iniciais: 99000 suscetíveis e 1000 infectados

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
    
    % Calcula o valor máximo absoluto para cada função y_i
    for i = 1:k
        M(i) = max(abs(Y(i, :)));
    end
end

%% Função do Sistema de EDOs - f
% Definimos o sistema de equações diferenciais conforme o modelo SEIQV.

function dy = f(t, y)
    % Parâmetros do modelo
    M = 1; p = 0.1; mu = 0.00001; rho = 0.00002;
    theta = 0.005; omega = 0.05; gamma = 0.001;
    beta1 = 0.0000009; beta2 = 0.00000093;
    alpha1 = 0.0001; alpha2 = 0.004;
    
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

%% Executar o Método e Gerar os Gráficos
% Usamos o método `Metodo` para calcular as aproximações e obter os gráficos
% das variáveis S, E, I, Q e V no intervalo de tempo.

[Y, M] = Metodo(k, n, a, b, ya, @f);

% Tempo para os gráficos
t = linspace(a, b, n + 1);

% Gerar gráficos para S, E, I, Q, V
figure;
plot(t, Y(1, :), 'DisplayName', 'Suscetíveis (S)');
hold on;
plot(t, Y(2, :), 'DisplayName', 'Expostos (E)');
plot(t, Y(3, :), 'DisplayName', 'Infectados (I)');
plot(t, Y(4, :), 'DisplayName', 'Quarentena (Q)');
plot(t, Y(5, :), 'DisplayName', 'Vacinados (V)');
xlabel('Tempo');
ylabel('População');
legend;
title('Evolução dos grupos S, E, I, Q, V ao longo do tempo');
grid on;
hold off;
