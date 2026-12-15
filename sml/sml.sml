(*
 * Standard ML Implementations
 * CS361 - Programming Languages
 * Ulyana Shyroka
 *)

(* Slides 13-15 *)
3;
1+3;
1.0;

(* Slides 17 *)
fun doubleReal(x) = x*2.0;
doubleReal(5.0);

fun double(x) = 2*x;
double(222);

fun min(x,y) = if x < y then x else y;
min(1,3);
min(3,1);

(* Slide 19 *)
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

(* Slides 14-15 *)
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

(* Slide 31 *)
fun concat(x,y) =
  if x = [] then y
  else hd(x):: concat(tl(x),y);
val test1 = concat([1,2],[3,4,5]);
val test2 = concat([],[1,2]);
val test3 = concat([1,2],[]);

(* Slide 32 *)
val emptyConcat : int list = concat([],[]);
[1,2] @ [3,4,5];

fun length(L) =
    if L = nil then 0 (*base case *)
    else 1 + length(tl(L));

val test1 = length([1,2,3]);
val test2 = length([[1,2],[3,4],[5,6]]);
val test3 = length([[1,2,3],[4,5],[6]]);
val test4 = length([] : int list);

(* Slide 34 *)
fun doubleall(L) =
    if L=[] then []
    else (2*hd(L))::doubleall(tl(L));
val doubleallResult = doubleall([1,3,5,7]);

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

(* Slide 35 *)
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

(* Slide 36 *)
(1,2) = (2,3);
[1,2] = [1,2,3];
[1,2] <> [1,2,3];

(* Slide 38: Reverse using pattern matching *)
fun reverse(nil) = nil
  | reverse(x::xs) = reverse(xs) @ [x];

reverse([1,2,3]);

(* Slide 40 *)
fun reverse1(nil) = nil
  | reverse1(x::L) = reverse1(L) @ [x];

reverse1([1,2,3]);
reverse1([1.0,2.0,3.0]);
reverse1(["a","b","c"]);

(* Slide 42 *)
apply(double,[1,3,5,7]);

map double [1,3,5,7];
map square [2,3,4];

(* Slide 43 *)
fun exp(x,0) = 1
  | exp(x,y) = x * exp(x,y-1);
exp(2,3);

fun exp1 x 0 = 1
  | exp1 x y = x * exp1 x (y-1);
exp1 2 3;

(* Slide 44 *)
val power3 = exp1 3;
val power10 = exp1 10;

power3 2;
power3 3;
power10 2;
power10 3;

(* Slides 45-46 *)
datatype Nat = Zero | Suc of Nat;

(* Addition *)
fun plus n Zero = n
  | plus n (Suc(p)) = Suc(plus n p);

plus (Suc(Zero)) (Suc(Zero));

(* Multiplication *)
fun times n Zero = Zero
  | times n (Suc(p)) = plus (times n p) n;

times (Suc(Zero)) (Suc(Zero));

(* Slide 47 *)
fun natint Zero = 0
  | natint (Suc(n)) = natint(n) + 1;

natint(Suc(Suc(Suc(Zero))));

(* Conversion from int to Nat *)
fun intnat 0 = Zero
  | intnat n = Suc(intnat(n-1));

intnat(3);

(* Slide 48 *)
datatype 'a BinaryTree =
    btempty
  | bt of 'a * 'a BinaryTree * 'a BinaryTree;

val Tree =
    bt(2,btempty,
        bt(3,btempty,
            bt(7,
                bt(6,
                    bt(5,btempty,btempty),
                    btempty),
                bt(8,btempty,btempty))));

(* Slide 49 *)
fun lookup(btempty,_) = false
  | lookup(bt(root:int,left,right),x:int) =
      if x = root then true
      else if x <= root then lookup(left,x)
      else lookup(right,x);

lookup(Tree,6);
lookup(Tree,1);
lookup(Tree,9);
lookup(Tree,8);
lookup(btempty,6);

(* Slide 50 *)
fun inorder(btempty) = []
  | inorder(bt(root,left,right)) =
      inorder(left) @ (root :: inorder(right));

fun preorder(btempty) = []
  | preorder(bt(root,left,right)) =
      root :: (preorder(left) @ preorder(right));

fun postorder(btempty) = []
  | postorder(bt(root,left,right)) =
      (postorder(left) @ postorder(right)) @ [root];

inorder(Tree);
preorder(Tree);
postorder(Tree);

(* Slides 51-52 *)
val Expression =
    bt("+",
        bt("*",
            bt("+",
                bt("2",btempty,btempty),
                bt("5",btempty,btempty)),
            bt("*",
                bt("3",btempty,btempty),
                bt("4",btempty,btempty))),
        bt("*",
            bt("1",btempty,btempty),
            bt("6",btempty,btempty)));

inorder(Expression);
preorder(Expression);
postorder(Expression);

(* Slides 53-55: Binary tree *)
fun left_subtree btempty = btempty
  | left_subtree(bt(_,left,_)) = left;

fun right_subtree btempty = btempty
  | right_subtree(bt(_,_,right)) = right;

exception label_has_nil_argument;

fun label btempty = raise label_has_nil_argument
  | label(bt(value,_,_)) = value;

(* Sample binary trees *)
val Tree1 = bt(3,btempty,btempty);

val Tree2 = bt(5,
    bt(1,btempty,btempty),
    btempty);

(* Slide 54 *)
val Tree3 = bt(7,
    bt(4,btempty,btempty),
    bt(12,btempty,btempty));

val Tree4 = bt("*",
    bt("/",
        bt("-",bt("7",btempty,btempty),
            bt("a",btempty,btempty)),
        bt("5",btempty,btempty)),
    bt("exp",
        bt("+",bt("a",btempty,btempty),
            bt("b",btempty,btempty)),
        bt("3",btempty,btempty)));
        
(* Slide 55: Binary tree testing *)
lookup(Tree,6);
lookup(Tree,1);
lookup(Tree,8);
lookup(Tree,9);
lookup(btempty,6);

inorder(Tree);
preorder(Tree);
postorder(Tree);

inorder(Expression);
preorder(Expression);
postorder(Expression);
