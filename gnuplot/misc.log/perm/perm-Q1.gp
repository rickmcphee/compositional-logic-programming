
set term latex
set output 'perm-Q1.tex'

set ylabel '\# Res\hskip3em'
set xlabel 'list length'
set xtics ("3" 3, "4" 4, "5" 5, "6" 6, "7" 7)
set xrange [3:7]

plot 'prolog-Q1.dat' title 'Prolog' with linespoints 1 1, 'fair-Q1.dat' title 'Fair SLD-resolution' with linespoints 4 4, 'OLDT-Q1.dat' title 'Fair OLDT-resolution' with linespoints 2 2, 'priority-Q1.dat' title 'Prioritised fair SLD-resolution' with linespoints 3 3

# set output '|ghostview perm-Q1.ps'

# pause -1 'Hit return to continue'
