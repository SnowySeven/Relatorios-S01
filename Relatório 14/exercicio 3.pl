treinado_por(naruto, kakashi).
treinado_por(sasuke, kakashi).
treinado_por(sakura, kakashi).
treinado_por(naruto, jiraiya).
treinado_por(nagato, jiraiya).
treinado_por(karin, orochimaru).

cla(naruto, uzumaki).
cla(sasuke, uchiha).
cla(sakura, haruno).
cla(nagato, uzumaki).
cla(karin, uzumaki).

rivais(A, B) :-
    treinado_por(A, M),
    treinado_por(B, M),
    A \= B,
    cla(A, C1),
    cla(B, C2),
    C1 \= C2.

:- initialization(main).

main :-
    rivais(naruto, Rival),
    write(Rival),
    nl,
    fail.
main :-
    halt.
