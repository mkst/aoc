// --- Day 5: Rhythmic Factory ---

d:()!();

replace:{"J"$ ssr[;string y;string z] each string (),x }
raw:{y+10*x}
mult:{x * y}
divv:{x div y}

d[enlist"[oct]"]:{(10 sv)each(8 vs)each(),x}
d[enlist"[bksp]"]:{x div 10}

d[enlist"[0->9]"]:replace[;0;9]
d[enlist"[1->9]"]:replace[;1;9]

d[enlist"[5]"]:raw[;5]
d[enlist"[7]"]:raw[;7]
d[enlist"[9]"]:raw[;9]

d[enlist"[*7]"]:mult[;7]
d[enlist"[*9]"]:mult[;9]

d[enlist"[/2]"]:divv[;2]
d[enlist"[/3]"]:divv[;3]

combos:(3#c) vs/:til prd 3#c:count i:" "vs first read0 `:input/05.txt

sum distinct raze {{y x}/[0;d[i x]]} each combos
/ 26802

seen:enlist 0;
todo:enlist 0;

di:d[i];

while[count todo;
    new:new where 10000>new:distinct raze di@\:todo;    
    seen,:todo:new except seen
 ];
sum seen
/38501760
