% rota(Origem, Destino, Meio)
rota(capital_do_oeste, nova_namek, nave).
rota(nova_namek, planeta_vegeta, nave).
rota(planeta_vegeta, planeta_freeza_79, nave).
rota(capital_do_oeste, kame_house, aviao).
rota(kame_house, planeta_freeza_79, nave).

% sitiada(Local): locais sob ataque (ex.: invadido por inimigos)
sitiada(planeta_vegeta).

%% ===== REGRAS =====

% 1) rota_segura(Origem, Destino): dá para ir sem entrar em nenhum
% local sitiado (nem no caminho, nem no destino).

% Caso base: existe rota de Origem para Destino E o Destino NÃO está sitiado.
rota_segura(Origem, Destino) :-
    rota(Origem, Destino, _),             % rota direta (qualquer meio)
    \+ sitiada(Destino).                  % destino não pode estar sitiado

% Passo recursivo: existe rota de Origem para um intermediário Z que NÃO
% está sitiado E existe rota segura de Z até o Destino.
rota_segura(Origem, Destino) :-
    rota(Origem, Z, _),                   % vai até o intermediário Z
    \+ sitiada(Z),                        % Z não pode estar sitiado
    rota_segura(Z, Destino).              % o resto do caminho também é seguro
