mestre(jiraiya, minato).
mestre(jiraiya, nagato).
mestre(jiraiya, naruto).
mestre(minato, kakashi).
mestre(kakashi, naruto).
mestre(kakashi, sasuke).
mestre(naruto, boruto).
mestre(sasuke, boruto).
mestre(sasuke, sarada).

% Caso base: M é mestre direto de D.
linhagem(M, D) :-
    mestre(M, D).

linhagem(M, D) :-
    mestre(M, Z),
    linhagem(Z, D).

:- initialization(main).

main :-
    linhagem(jiraiya, Discipulo),
    write(Discipulo),
    nl,
    fail.
main :-
    halt.
