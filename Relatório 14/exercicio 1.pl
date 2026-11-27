treinado_por(boruto, sasuke).
treinado_por(boruto, naruto).
treinado_por(sarada, sasuke).
treinado_por(kakashi, minato).
treinado_por(sasuke, kakashi).
treinado_por(naruto, kakashi).
treinado_por(mitsuki, orochimaru).

chakra(boruto, raio).
chakra(sarada, raio).
chakra(sarada, fogo).
chakra(sasuke, fogo).
chakra(sasuke, raio).
chakra(naruto, vento).
chakra(mitsuki, raio).

aprendiz_de_elite(Ninja) :-
    ( treinado_por(Ninja, kakashi) ; treinado_por(Ninja, sasuke) ),
    ( chakra(Ninja, raio) ; chakra(Ninja, fogo) ).

:- initialization(main).

main :-
    aprendiz_de_elite(Ninja),
    write(Ninja),
    nl,
    fail.
main :-
    halt.
