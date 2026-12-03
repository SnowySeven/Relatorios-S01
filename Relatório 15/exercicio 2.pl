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

troca(C1, C2) :-
    (rota(C1, C2, _) ; rota(C2, C1, _)),
    reino(C1, R1),
    reino(C2, R2),
    R1 \= R2,
    produz(C1, Produto),
    \+ produz(C2, Produto).

:- initialization(main).

main :-
    setof(Cidade, troca(rocha_negra, Cidade), Cidades),
    imprimir(Cidades),
    halt.

imprimir([]).
imprimir([Cidade|Resto]) :-
    write(Cidade),
    nl,
    imprimir(Resto).
