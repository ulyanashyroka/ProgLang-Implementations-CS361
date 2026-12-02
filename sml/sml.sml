3;
1+3;
1.0;

(* real-valued double *)
fun double(x) = x*2.0;
double(5.0);

fun min(x,y) = if x < y then x else y;
min(1,3);
min(3,1);

(* Nonnegative inputs for fact and sum *)
fun fact(x) =
    if x < 0 then raise Domain
    else if x = 0 then 1
    else x*fact(x-1);
fact(5);

fun sum(n) =
    if n < 0 then raise Domain
    else if n = 0 then 0
    else n + sum(n-1);
sum(8);

(* Slide 7 *)
fun f(x : real,y : real) = x*x+y+1.5;
f(2.0,3.0);

(* Slides 14-16 *)
Math.sqrt(2.0);
not(true);
true andalso false;
val three = 3;
val five = 3+2;
three+five;

(* Slide 18 *)
fun max(x : int,y : int,z : int) =
    if x > y andalso x > z then x
    else if y > z then y else z;
val maxResult = max(3,2,2);

(* Slide 19 *)
fun factorial(x) =
    if x < 0 then raise Domain
    else if x = 0 then 1
    else x*factorial(x-1);
val factorialResult = factorial(5);
factorial(10);

(* Slide 20: positive integers *)
fun gcd(m : int,n : int) =
    if m <= 0 orelse n <= 0 then raise Domain
    else if m = n then n
    else if m > n then gcd(m-n,n)
    else gcd(m,n-m);
val gcdResult = gcd(12,30);
gcd(1,20);
gcd(126,2357);
gcd(125,56345);

(* Slides 22-23 *)
val t1 = (1,2,3);
val t2 = (4,(5.0,6));
val t3 = (7,8.0,"nine");
#1(t1);
#1(t2);
#2(t2);
#2(#2(t2));
#3(t3);

(* Slides 24-28 *)
[1,2,3];
[true,false,true];
[[1,2,3],[4,5],[6]];
[] : int list;
nil : int list;
hd([1,2,3]);
tl([1,2,3]);
hd([[1,2],[3]]);
tl([[1,2],[3]]);
5::[];
1::[2,3];
[1,2]::[[3],[4,5,6,7]];
[1,2,3]=[1,2,3];
[1,2]=[2,1];
tl([1])=[];


(*slide 31*)
fun concat(x,y) =
  if x = [] then y
  else hd(x):: concat(tl(x),y);
val test1 = concat([1,2],[3,4,5]);
val test2 = concat([],[1,2]);
val test3 = concat([1,2],[]);

(* Slide 32 *)
val emptyConcat : int list = concat([],[]);
[1,2] @ [3,4,5];

(*slide 32*)
fun length(L) =
    if L = nil then 0 (*base case *)
    else 1 + length(tl(L));

val test1 = length([1,2,3]);
val test2 = length([[1,2],[3,4],[5,6]]);
val test3 = length([[1,2,3],[4,5],[6]]);
val test4 = length([] : int list);

(* double all *)
fun doubleall(L) =
    if L=[] then []
    else (2*hd(L))::doubleall(tl(L));
val doubleall = doubleall[1,3,5,7];
val it = [2,6,10,14] : int list

fun filter_even(L) =
if L = [] 
then []
else 
    if hd(L) mod 2 = 0 
    then hd(L) :: filter_even(tl(L))
    else filter_even(tl(L));
val test1 = filter_even([1,2,3,4,5,6]);
val test2 = filter_even([10,15,20,25,30]);
val test3 = filter_even([1,3,5,7]);

fun sum_list(L) =
    if L = [] then 0
    else hd(L) + sum_list(tl(L));
val test5 = sum_list([1,2,3,4,5]);
val test6 = sum_list([10,20,30]);
val test7 = sum_list([]);
val test8 = sum_list([2,4,6,8]);

fun gcd(n : int,m : int) =
    if n <= 0 orelse m <= 0 then raise Domain
    else if n = m then n
    else if m > n then gcd(m-n,n)
    else gcd(n-m,m);
gcd(3,6);
gcd(6,3);

(* Slide 35s *)
fun reverse(L) =
    if L = nil then nil
    else reverse(tl(L)) @ [hd(L)];
reverse([0,1,2]);
val emptyReverse : int list = reverse(nil);

(* Slides 38-40*)
fun fact(0) = 1 
  | fact(n) = n * fact(n-1);
val factorialResult = fact(5);

fun length(nil) = 0
  | length(h::t) = 1 + length(t);
val lengthResult = length([10,20,30,40]);

fun concat([], L) = L
  | concat (h::t, L) = h :: concat(t,L);
val concatResult = concat([1,2,3], [4,5,6]);

fun doubleall(L) = if (L=nil) then [] 
else (2*hd(L))::doubleall(tl(L));
doubleall([2,3,5]);

fun reverse(L) = if (L=nil) then nil 
else reverse( tl(L)) @[hd(L)] ;
reverse([0,1,2]);

fun sumlist(L) = if (L = nil) then 0 
else hd(L) + sumlist(tl(L));
sumlist([1,2,5]);

fun filter_even(L) = if (L=nil) then [] 
else if hd(L) mod 2 = 0 then [hd(L)] @ filter_even(tl(L))
else filter_even(tl(L));
filter_even([1,2,3,4,5,6]);

fun fact(0) = 1
  |fact(n) = n*(fact(n-1));
fact(5);

fun apply(f,L) =
    if L = [] then []
    else f(hd(L))::apply(f,tl(L));

fun square(x) = (x:int)*x;
apply(square,[2,3,4]);  (* [4,9,16] *)
