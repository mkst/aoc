// --- Day 4: Perilous Pier ---

f:{[x;m] 1 + first where {[v;p;y] all 2>count each distinct each v group p mod y }[x p;p:where x<>"?";] each 1+til m}

sum f'[;count each i] i:read0 `:input/04.txt
/7904

f[;2500] raze i
/1613
