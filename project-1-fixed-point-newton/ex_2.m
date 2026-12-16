

function ex_2(f, df, x0, epsilon, nmax)
    % f: função cujo zero queremos encontrar
    % df: derivada da função f
    % x0: valor inicial
    % epsilon: precisão desejada
    % nmax: número máximo de iterações

    % Inicializar a variável para a iteração
    xn = x0; % Iniciar com o valor inicial dado
    iter = 0; % Contador de iterações
    
    % Exibir o valor inicial
    fprintf('Iteração %d: x = %.10f\n', iter, xn);
    
    % Iniciar o ciclo de iterações
    while iter < nmax
        % Calcular o valor da próxima iteração usando a fórmula do método de Newton
        xn_next = xn - f(xn) / df(xn);
        
        % Exibir a iteração atual
        fprintf('Iteração %d: x = %.10f\n', iter + 1, xn_next);
        
        % Verificar a condição de paragem
        if abs(xn_next - xn) < epsilon
            fprintf('Raiz encontrada: %.10f após %d iterações.\n', xn_next, iter + 1);
            return;
        end
        
        % Atualizar o valor de xn para a próxima iteração
        xn = xn_next;
        iter = iter + 1;
    end
    
    % Se não encontramos a raiz no número máximo de iterações
    fprintf('Não foi possível encontrar uma raiz com a precisão exigida após %d iterações.\n', nmax);
end
