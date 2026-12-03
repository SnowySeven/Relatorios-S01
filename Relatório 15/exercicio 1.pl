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

alianca(aurelia, norvia).
alianca(sulmar, aurelia).

base(lia, solaris).
base(oren, forte_cinza).
base(tavi, coral).
base(bruk, rocha_negra).
base(mira, porto_azul).
base(sael, areia_dourada).
base(ivo, gelo_alto).
base(dara, brasa).

licenca(lia, aurelia).
licenca(oren, aurelia).
licenca(oren, norvia).
licenca(tavi, aurelia).
licenca(bruk, aurelia).
licenca(mira, sulmar).
licenca(sael, aurelia).
licenca(ivo, norvia).
licenca(dara, aurelia).

banido(sael).

aliado(R1, R2) :-
    alianca(R1, R2) ; alianca(R2, R1).

mercador_apto(Mercador, Reino) :-
    licenca(Mercador, Reino),
    base(Mercador, Cidade),
    reino(Cidade, R1),
    (R1 = Reino ; aliado(R1, Reino)),
    \+ banido(Mercador).
    :- initialization(main).

main :-
    mercador_apto(Mercador, aurelia),
    write(Mercador),
    nl,
    fail.

main :- halt.
