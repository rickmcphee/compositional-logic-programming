
set term latex
set output 'isort-Q2.tex'

set ylabel '\# Res\hskip3em'
set xlabel 'list length'
set yrange [:30000]

plot 'OLDT-Q2.dat' title 'Fair OLDT-resolution' with linespoints 2 2, 'priority-Q2.dat' title 'Prioritised fair SLD-resolution' with linespoints 3 3

# set output '|ghostview isort-Q2.ps'

# pause -1 'Hit return to continue'
