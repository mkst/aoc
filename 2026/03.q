// --- Day 3: Foggy Forest ---

pairs:{raze x,/:'1_(1_)\[x]}

i:"#"=read0 `:input/03.txt

/sum raze {{r:i[x+y[1]-y[0]]; 2=sum r@'/:y}[x;] flip pairs where y}'[til count i;] i
/ 400

sq:{[x0;x1;y0;y1] d0:y0-x0;d1:y1-x1; ((x0+d1;x1-d0);(y0+d1;y1-d0)) }

t:raze{x,/:where y}'[til count i;i]

sum raze {[r;k;tci;wei] {[x0;x1;y0;y1] 2=sum i ./:sq[x0;x1;y0;y1]}[r;k;]./:raze {[r;k;tree] r,/:k where tree < k}'[r _ tci;r _ wei; k]}[;;til count i; where each i] .'t
/ 2228