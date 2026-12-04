% rota(Origem, Destino, Meio)
rota(capital_do_oeste, nova_namek, nave).
rota(nova_namek, planeta_vegeta, nave).
rota(planeta_vegeta, planeta_freeza_79, nave).
rota(capital_do_oeste, kame_house, aviao).
rota(kame_house, monte_paozu, nuvem_voadora).

%% ===== REGRAS =====

% 1) por_meio(Origem, Destino, Meio):
% dá para ir de Origem até Destino usando só rotas daquele Meio.

% Caso base: existe uma rota de Origem para Destino por esse Meio.
por_meio(Origem, Destino, Meio) :-
    rota(Origem, Destino, Meio).

% Passo recursivo: existe rota de Origem para um intermediário Z por esse
% Meio E de Z se chega ao Destino pelo mesmo Meio.
por_meio(Origem, Destino, Meio) :-
    rota(Origem, Z, Meio),                % anda um trecho pelo Meio
    por_meio(Z, Destino, Meio).           % continua pelo MESMO Meio
