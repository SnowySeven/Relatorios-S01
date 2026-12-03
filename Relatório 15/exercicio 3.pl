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

por_meio(Origem, Destino, Meio) :-
    rota(Origem, Destino, Meio).

por_meio(Origem, Destino, Meio) :-
    rota(Origem, Z, Meio),
    por_meio(Z, Destino, Meio).

:- initialization(main).

main :-
    por_meio(solaris, Destino, estrada),
    write(Destino),
    nl,
    fail.

main :- halt.
