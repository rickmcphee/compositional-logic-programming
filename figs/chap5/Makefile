#
# TransFig makefile
#

all: sublist.tex 

# translation into latex

sublist.tex: sublist.fig Makefile
	fig2dev -L latex sublist.fig > sublist.tex
clean::
	rm -f sublist.tex

