% RELATÓRIO 15 --> BANCO DE DADOS: ROTAS COMERCIAIS DE VALDORIA


% Fatos: Reino de cada cidade (cidade, reino)
reino(solaris, aurelia).
reino(vila_rio, aurelia).
reino(porto_azul, aurelia).
reino(pinhal, norvia).
reino(forte_cinza, norvia).
reino(gelo_alto, norvia).
reino(coral, sulmar).
reino(areia_dourada, sulmar).
reino(brasa, kragh).
reino(rocha_negra, kragh).

% Fatos: Alianças entre reinos (reinoA, reinoB) - valem nos DOIS sentidos
alianca(aurelia, norvia).
alianca(sulmar, aurelia).

% Fatos: Rotas de mão única (origem, destino, meio) - meio: estrada, rio ou mar
rota(solaris, vila_rio, estrada).
rota(solaris, pinhal, estrada).
rota(vila_rio, porto_azul, rio).
rota(vila_rio, pinhal, rio).
rota(pinhal, forte_cinza, estrada).
rota(pinhal, rocha_negra, estrada).
rota(forte_cinza, gelo_alto, estrada).
rota(porto_azul, coral, mar).
rota(porto_azul, areia_dourada, mar).
rota(coral, areia_dourada, mar).
rota(areia_dourada, brasa, estrada).
rota(brasa, rocha_negra, estrada).
rota(gelo_alto, rocha_negra, rio).

% Fatos: Cidades sitiadas (cidade) - ninguém entra nem passa por elas
sitiada(pinhal).
sitiada(coral).

% Fatos: Produção de cada cidade (cidade, produto)
produz(solaris, tecido).
produz(solaris, vinho).
produz(vila_rio, trigo).
produz(vila_rio, peixe).
produz(porto_azul, peixe).
produz(porto_azul, sal).
produz(pinhal, madeira).
produz(pinhal, ferro).
produz(forte_cinza, ferro).
produz(gelo_alto, pele).
produz(coral, perola).
produz(coral, peixe).
produz(areia_dourada, especiaria).
produz(areia_dourada, sal).
produz(brasa, carvao).
produz(rocha_negra, ferro).
produz(rocha_negra, carvao).

% Fatos: Cidade-base de cada mercador (mercador, cidade)
base(lia, solaris).
base(oren, forte_cinza).
base(tavi, coral).
base(bruk, rocha_negra).
base(mira, porto_azul).
base(sael, areia_dourada).
base(ivo, gelo_alto).
base(dara, brasa).

% Fatos: Licenças de comércio (mercador, reino)
licenca(lia, aurelia).
licenca(oren, aurelia).
licenca(oren, norvia).
licenca(tavi, aurelia).
licenca(bruk, aurelia).
licenca(mira, sulmar).
licenca(sael, aurelia).
licenca(ivo, norvia).
licenca(dara, aurelia).

% Fatos: Mercadores banidos (mercador)
banido(sael).


% EXERCÍCIO 1 - MERCADOR APTO


% Regra 1: aliança nos dois sentidos
aliado(R1, R2) :- alianca(R1, R2).
aliado(R1, R2) :- alianca(R2, R1).

% Regra 1.2: licença + cidade-base no reino (ou em reino aliado) + não banido
mercador_apto(Mercador, Reino) :-
    licenca(Mercador, Reino),
    base(Mercador, Cidade),
    reino(Cidade, ReinoBase),
    ( ReinoBase = Reino ; aliado(ReinoBase, Reino) ),
    \+ banido(Mercador).

% Query 1: quais mercadores estão aptos a negociar em aurelia?
% ?- mercador_apto(M, aurelia).



% EXERCÍCIO 2 - TROCA ENTRE VIZINHOS

% Regra 2: rota direta (qualquer sentido), reinos diferentes
% e C1 produz algo que C2 não produz
troca(C1, C2) :-
    ( rota(C1, C2, _) ; rota(C2, C1, _) ),
    reino(C1, R1),
    reino(C2, R2),
    R1 \= R2,
    produz(C1, Produto),
    \+ produz(C2, Produto).

% Query 2: com quais cidades rocha_negra pode fazer troca?
% ?- troca(rocha_negra, C).



% EXERCÍCIO 3 - VIAGEM POR UM SÓ MEIO


% Regra 3: caso base
por_meio(Origem, Destino, Meio) :-
    rota(Origem, Destino, Meio).

% Regra 3: passo recursivo (mesmo meio até o fim)
por_meio(Origem, Destino, Meio) :-
    rota(Origem, Z, Meio),
    por_meio(Z, Destino, Meio).

% Query 3: aonde se chega saindo de solaris só por estrada?
% ?- por_meio(solaris, D, estrada).



% EXERCÍCIO 4 - ROTA SEGURA


% Regra 4: caso base (destino não sitiado)
rota_segura(Origem, Destino) :-
    rota(Origem, Destino, _),
    \+ sitiada(Destino).

% Regra 4: passo recursivo (intermediário não sitiado)
rota_segura(Origem, Destino) :-
    rota(Origem, Z, _),
    \+ sitiada(Z),
    rota_segura(Z, Destino).

% Query 4: a quais cidades solaris chega com segurança? E até forte_cinza, dá?
% ?- rota_segura(solaris, D).
% ?- rota_segura(solaris, forte_cinza).