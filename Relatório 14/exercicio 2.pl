natureza(sasuke, fogo).
natureza(sasuke, raio).
natureza(naruto, vento).
natureza(sarada, fogo).
natureza(sarada, raio).
natureza(boruto, raio).
natureza(boruto, vento).
natureza(gaara, vento).
natureza(gaara, terra).

vila(sasuke, konoha).
vila(naruto, konoha).
vila(sarada, konoha).
vila(boruto, konoha).
vila(gaara, areia).

ninja_versatil(Ninja) :-
    natureza(Ninja, X),
    natureza(Ninja, Y),
    X \= Y,
    vila(Ninja, konoha).

:- initialization(main).

main :-
    ninja_versatil(Ninja),
    write(Ninja),
    nl,
    fail.
main :-
    halt.
