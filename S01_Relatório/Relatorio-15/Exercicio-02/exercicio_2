% cidade_reino(Local, Planeta)
cidade_reino(capital_do_oeste, terra).
cidade_reino(kame_house, terra).
cidade_reino(nova_namek, namekusei).
cidade_reino(planeta_vegeta, sayajin).

% rota(Origem, Destino, Meio): rota direta entre dois locais
rota(capital_do_oeste, nova_namek, nave).
rota(planeta_vegeta, capital_do_oeste, nave).
rota(kame_house, capital_do_oeste, aviao).

% produz(Local, Produto)
produz(capital_do_oeste, capsula).
produz(capital_do_oeste, senzu).
produz(nova_namek, senzu).
produz(nova_namek, esferas_do_dragao).
produz(planeta_vegeta, armadura_saiyajin).
produz(kame_house, tartaruga).

%% ===== REGRA =====

% 1) troca(C1, C2): verdadeira SE
% existe rota direta entre C1 e C2 (em qualquer sentido) E
% as duas são de planetas diferentes E
% C1 produz algum produto que C2 NÃO produz.
troca(C1, C2) :-
    (   rota(C1, C2, _)                   % rota de C1 para C2
    ;   rota(C2, C1, _)                   % OU de C2 para C1
    ),
    cidade_reino(C1, R1),                 % planeta de C1
    cidade_reino(C2, R2),                 % planeta de C2
    R1 \= R2,                             % planetas diferentes
    produz(C1, Produto),                  % C1 produz algum produto
    \+ produz(C2, Produto).               % que C2 NÃO produz
