% Exportado do Live Script ex_1_c.mlx

%% Projeto 2 - Exercício 1.c - Cálculo de X_tau e Taxa de Convergência
% Este Live Script calcula os valores de X_tau = (S_tau(10), E_tau(10), I_tau(10), Q_tau(10), V_tau(10))
% para diferentes passos τ (0.1, 0.05, 0.025, 0.0125) no instante t = 10, usando o método dos trapézios.
% A tabela final mostra a diferença entre soluções e a taxa de convergência.

% Parâmetros gerais do modelo e condições iniciais
k = 5;                   % Número de equações no sistema (S, E, I, Q, V)
a = 0;                   % Início do intervalo de tempo
b = 10;                  % Fim do intervalo de interesse para cálculo em t=10
ya = [99000; 0; 1000; 0; 0]; % Condições iniciais

% Passos de tempo a serem considerados
taus = [0.1, 0.05, 0.025, 0.0125];

% Inicializar matriz para armazenar resultados
X_tau_results = zeros(length(taus), k);
differences = zeros(length(taus) - 1, 1);
convergence_rates = zeros(length(taus) - 2, 1);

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

%% Cálculo das Soluções X_tau para Cada Passo τ
for idx = 1:length(taus)
    tau = taus(idx);
    n = (b - a) / tau;  % Calcula o número de passos para o intervalo
    
    % Executa o método para o passo τ
    [Y, ~] = Metodo(k, n, a, b, ya, @f);
    
    % Armazena a solução no instante t = 10
    X_tau_results(idx, :) = Y(:, end)';
end

%% Cálculo das Diferenças e Taxas de Convergência
for i = 1:length(taus) - 1
    differences(i) = norm(X_tau_results(i, :) - X_tau_results(i + 1, :), 2);
end
for i = 1:length(taus) - 2
    convergence_rates(i) = differences(i) / differences(i + 1);
end

%% Exibição da Tabela com Resultados
% Tabela com os valores de τ, soluções em t=10, diferenças e taxas de convergência
tau_col = taus';
table_data = table(tau_col, X_tau_results(:, 1), X_tau_results(:, 2), ...
    X_tau_results(:, 3), X_tau_results(:, 4), X_tau_results(:, 5), ...
    [differences; NaN], [convergence_rates; NaN; NaN], ...
    'VariableNames', {'τ', 'S(10)', 'E(10)', 'I(10)', 'Q(10)', 'V(10)', '||Xτ - Xτ/2||2', 'rτ'});

disp('Tabela de Resultados para X_tau e Taxas de Convergência:');
disp(table_data);
