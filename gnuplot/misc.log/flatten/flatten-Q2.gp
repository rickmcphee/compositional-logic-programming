
set term latex
set output 'flatten-Q2.tex'

set ylabel '\# Res\hskip3em'
set xlabel 'tree size'

plot 'fair-Q2.dat' title 'Fair SLD-resolution' with linespoints 4 4, 'OLDT-Q2.dat' title 'Fair OLDT-resolution' with linespoints 2 2, 'priority-Q2.dat' title 'Prioritised fair SLD-resolution' with linespoints 3 3

# set output '|ghostview flatten-Q2.ps'

# pause -1 'Hit return to continue'
