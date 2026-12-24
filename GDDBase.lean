import Std
namespace GDD
set_option maxRecDepth 100000
set_option maxHeartbeats 0
def pairs : List Nat → List (Nat × Nat)
  | [] => []
  | x::xs => (xs.map (fun y => (x,y))) ++ pairs xs
def translate (n t x : Nat) := if x == n then n else (x+t)%n
def validBlock (n : Nat) (b : List Nat) : Bool :=
  b.length == 4 && b.eraseDups.length == 4 && b.all (· ≤ n)
def stab (n : Nat) (b : List Nat) : Nat :=
  ((List.range n).filter (fun t => b.all (fun x => b.contains (translate n t x)))).length
def diff (n : Nat) (p : Nat × Nat) : Nat :=
  if p.1 == n || p.2 == n then 0 else
  let delta := max p.1 p.2 - min p.1 p.2
  min delta (n-delta)
def orbitSize (n d : Nat) : Nat :=
  if d != 0 && 2*d == n then n/2 else n
def score (n d : Nat) (B : List (List Nat)) : Nat :=
  (B.map (fun b => (n/stab n b) * ((pairs b).filter (fun p => diff n p == d)).length)).sum
def valid (n a b : Nat) (B : List (List Nat)) : Bool :=
  n ≥ 4 && B.all (validBlock n) &&
  (List.range (n/2+1)).all (fun d =>
    score n d B == (if d == 0 then b else a)*orbitSize n d)
end GDD
