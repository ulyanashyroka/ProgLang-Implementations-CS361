
/*
 * Prolog Unit Tests
 * CS361 - Programming Languages
 * Ulyana Shyroka
 *
 * Tests based on lecture slide implementations.
 */

:- ensure_loaded('slides_shyroka.pl').
:- begin_tests(prolog_slides).

/* Slides 7-10 */
test(socrates_mortal) :-
    mortal(socrates).

test(unknown_person, [fail]) :-
    mortal(plato).


/* Slide 20 */
test(propositional_logic) :-
    c.


/* Slides 21-22 */
test(parent) :-
    p(alexandra, george5).

test(grandparent, [nondet]) :-
    g(victoria, george5).

test(parents, [true(L == [edward7, alexandra])]) :-
    findall(X, p(X, george5), L).


/* Slide 23 */
test(compound_terms, [true([X,Y] == [bill,john])]) :-
    brotherof(john,X) = brotherof(Y,bill).

test(identical_terms) :-
    b = b.

test(different_terms, [fail]) :-
    john = mary.


/* Slides 29-31 */
test(likes) :-
    likes(john,mary).

test(backtracking, [true(L == [sue,tom])]) :-
    findall(X, likes(mary,X), L).


/* Slide 33 */
test(f_zero, [true(Y == 1), nondet]) :-
    f(0,Y).

test(f_positive, [true(Y == 5)]) :-
    f(3,Y).

test(double, [true(Y == 10)]) :-
    g_double(5,Y).

test(h_expression, [true(Z == 46)]) :-
    h(3,5,Z).


/* Slide 34 */
test(shared_language, [nondet]) :-
    talkswith(allen,mary).

test(different_languages, [fail]) :-
    talkswith(allen,bob).


/* Recursive definitions */
test(fibonacci, [true(R == 8), nondet]) :-
    fib(5,R).

test(factorial, [true(R == 120), nondet]) :-
    factorial(5,R).


/* Slide 39 */
test(member_exists, [nondet]) :-
    member_slide(3,[2,3,5]).

test(member_absent, [fail]) :-
    member_slide(4,[2,3,5]).


/* Slide 40*/
test(concatenation, [true(R == [1,2,3,4])]) :-
    append1([1,2],[3,4],R).


/* Slide 41 */
test(cut, [true(L == [1])]) :-
    findall(X, f_cut(0,X), L).


/* Slide 42 */
test(bubble_sort, [true(S == [1,2,3,5])]) :-
    bsort([5,2,3,1],S).

test(empty_list, [true(S == [])]) :-
    bsort([],S).

:- end_tests(prolog_slides).