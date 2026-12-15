
/*
 * Prolog Implementations
 * CS361 - Programming Languages
 * Ulyana Shyroka
 */

 /* Slides 7–10: Socrates */
man(socrates).
mortal(X) :- man(X).

 /* Slide 20: propositional case */
e.
f.
b.

c :- a, b.
a :- e, f.

/* Slides 21-22: logic program */
p(edward7, george5).
p(victoria, edward7).
p(alexandra, george5).
p(george6, elizabeth2).
p(george5, george6).

g(X, Y) :- p(X, Z), p(Z, Y).

/* Slide 23: Unification */
% ?- brotherof(john, X) = brotherof(Y, bill).
% X = bill,
% Y = john.

% Identical terms match.
% ?- b = b.
% true.

% Different constants cannot match.
% ?- john = mary.
% false.

/* Slides 29-31: likes and backtracking */
likes(john, mary).
likes(mary, sue).
likes(mary, tom).

/* Slide 33: explicit numerical definitions */
f(0, 1).
f(X, 5) :- X > 0.

g_double(X, Y) :- Y is 2*X.
h(X, Y, Z) :- Z is 3*X*Y+1.

/* Slide 34: languages */
speaks(allen, russian).
speaks(bob, english).
speaks(mary, russian).
speaks(mary, english).

talkswith(Person1, Person2) :-
    speaks(Person1, L),
    speaks(Person2, L),
    Person1 \= Person2.

/* Fibonacci */
fib(0, 1).
fib(1, 1).
fib(N, R) :-
    N > 1,
    N1 is N-1,
    N2 is N-2,
    fib(N1, R1),
    fib(N2, R2),
    R is R1+R2.
factorial(0, 1).
factorial(N, Result) :-
    N > 0,
    M is N-1,
    factorial(M, SubResult),
    Result is N*SubResult.

/* Slide 39:List membership */
member_slide(X, [X|_]).
member_slide(X, [_|T]) :-
    member_slide(X, T).

/* Slide 40: append */
append1([], X, X).
append1([H|T], Y, [H|Z]) :-
    append1(T, Y, Z).

/* Slide 41: cut */
f_cut(0, 1) :- !.
f_cut(_, 5).

/* Slide 42: bubble sort */
bsort(L, S) :-
    append(U, [A, B|V], L),
    B < A,
    !,
    append(U, [B, A|V], M),
    bsort(M, S).
bsort(L, L).
