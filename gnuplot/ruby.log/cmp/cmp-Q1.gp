
set term latex
set output 'cmp-Q1.tex'

set ylabel '\# Res\hskip3em'
set xlabel 'Peano natural number in second component of pair'

plot 'fairSLD-Q1.dat' title 'Fair SLD-resolution' with linespoints 4 4, 'OLDT-Q1.dat' title 'Fair OLDT-resolution' with linespoints 2 2, 'priority-Q1.dat' title 'Prioritised fair SLD-resolution' with linespoints 3 3

# set output '|ghostview cmp-Q1.ps'

# pause -1 'Hit return to continue'
