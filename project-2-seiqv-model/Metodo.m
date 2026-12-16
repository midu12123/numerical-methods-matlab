function [Y, M] = Metodo(k, n, a, b, ya, f)
    % Calcula o passo do intervalo
    tau = (b - a) / n;
    
    % Inicializa os vetores de resultados
    Y = zeros(k, n + 1);
    M = zeros(1, k);
    
    % Condições iniciais
    Y(:, 1) = ya;
    
    % Loop para cada passo do intervalo
    for j = 1:n
        t_j = a + (j - 1) * tau;     % Tempo atual
        Y_prev = Y(:, j);            % Valores anteriores
        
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
