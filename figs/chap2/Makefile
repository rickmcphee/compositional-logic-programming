#
# TransFig makefile
#

all: append-unfair.tex sum1.tex sum2.tex 

# translation into latex

append-unfair.tex: append-unfair.fig Makefile
	fig2dev -L latex append-unfair.fig > append-unfair.tex
clean::
	rm -f append-unfair.tex


# translation into latex

sum1.tex: sum1.fig Makefile
	fig2dev -L latex sum1.fig > sum1.tex
clean::
	rm -f sum1.tex


# translation into latex

sum2.tex: sum2.fig Makefile
	fig2dev -L latex sum2.fig > sum2.tex
clean::
	rm -f sum2.tex

