% alianca(Planeta1, Planeta2): aliança registrada em UM sentido só
alianca(terra, namekusei).
alianca(sayajin, terra).

% licenca(Guerreiro, Planeta): guerreiro tem licença para lutar no planeta
licenca(goku, terra).
licenca(piccolo, terra).
licenca(vegeta, terra).
licenca(freeza, terra).
licenca(majin_boo, terra).

% cidade_base(Guerreiro, Local): onde o guerreiro mora
cidade_base(goku, monte_paozu).
cidade_base(piccolo, nova_namek).
cidade_base(vegeta, planeta_vegeta).
cidade_base(freeza, planeta_freeza_79).
cidade_base(majin_boo, monte_paozu).

% cidade_reino(Local, Planeta): a que planeta o local pertence
cidade_reino(monte_paozu, terra).
cidade_reino(nova_namek, namekusei).
cidade_reino(planeta_vegeta, sayajin).
cidade_reino(planeta_freeza_79, imperio_freeza).

% banido(Guerreiro): guerreiros proibidos de lutar
banido(majin_boo).

%% ===== REGRAS =====

% 1) A aliança vale nos dois sentidos:
% aliado(R1, R2) é verdadeira SE existe alianca(R1,R2) OU alianca(R2,R1).
aliado(R1, R2) :- alianca(R1, R2).   % sentido direto
aliado(R1, R2) :- alianca(R2, R1).   % sentido inverso

% 2) guerreiro_apto(Guerreiro, Planeta):
% tem licença para o Planeta E
% a cidade-base é desse Planeta OU de um planeta aliado E
% NÃO está banido.
guerreiro_apto(Guerreiro, Planeta) :-
    licenca(Guerreiro, Planeta),          % tem licença para o planeta
    cidade_base(Guerreiro, Local),        % descobre onde ele mora
    cidade_reino(Local, PlanetaBase),     % descobre o planeta desse local
    (   PlanetaBase = Planeta             % mora no próprio planeta
    ;   aliado(PlanetaBase, Planeta)      % OU mora em planeta aliado
    ),
    \+ banido(Guerreiro).                 % NÃO pode estar banido
