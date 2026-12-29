
set term latex
set output 'isort-Q1.tex'

set ylabel '\# Res\hskip3em'
set xlabel 'list length'

plot 'OLDT-Q1.dat' title 'Fair OLDT-resolution' with linespoints 2 2, 'priority-Q1.dat' title 'Prioritised fair SLD-resolution' with linespoints 3 3

# set output '|ghostview isort-Q1.ps'

# pause -1 'Hit return to continue'
