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

sitiada(pinhal).
sitiada(coral).

rota_segura(Origem, Destino) :-
    rota(Origem, Destino, _),
    \+ sitiada(Destino).

rota_segura(Origem, Destino) :-
    rota(Origem, Z, _),
    \+ sitiada(Z),
    rota_segura(Z, Destino).

:- initialization(main).

main :-
    rota_segura(solaris, Destino),
    write(Destino),
    nl,
    fail.

main :-
    write('Rota segura ate forte_cinza: '),
    (rota_segura(solaris, forte_cinza) ->
        write(true) ; write(false)),
    nl,
    halt.
