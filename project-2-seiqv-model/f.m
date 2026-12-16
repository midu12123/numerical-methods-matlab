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
