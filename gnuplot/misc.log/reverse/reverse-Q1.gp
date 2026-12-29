
set term latex
set output 'reverse-Q1.tex'

set ylabel '\# Res\hskip3em'
set xlabel 'list length'

plot 'prolog-Q1.dat' title 'Prolog' with linespoints 1 1, 'fair-Q1.dat' title 'Fair SLD-resolution' with linespoints 4 4, 'OLDT-Q1.dat' title 'Fair OLDT-resolution' with linespoints 2 2, 'priority-Q1.dat' title 'Prioritised fair SLD-resolution' with linespoints 3 3

# set output '|ghostview reverse-Q1.ps'

# pause -1 'Hit return to continue'
