
set term latex
set output 'flatten-Q1.tex'

set ylabel '\# Res\hskip3em'
set xlabel 'list length'
set xrange[2:8]

plot 'prolog-Q1.dat' title 'Prolog' with linespoints 1 1, 'OLDT-Q1.dat' title 'Fair OLDT-resolution' with linespoints 2 2, 'priority-Q1.dat' title 'Prioritised fair SLD-resolution' with linespoints 3 3

# set output '|ghostview flatten-Q1.ps'

# pause -1 'Hit return to continue'
