// --- Day 2: Fulminating Farmland ---

wp:"roygbv"

f:{first {(first[x]+$[y=n:last x;count wp;((wp?n)rotate wp)?y];y)}/[(0;first wp);x]}

f i:first read0 `:input/02.txt
/3397

f raze {(0^x w)#'w:"rvbgyo"} count each group i
/5515
