#
# TransFig makefile
#

all: append-fair.tex close.tex frontier.tex 

# translation into latex

append-fair.tex: append-fair.fig Makefile
	fig2dev -L latex append-fair.fig > append-fair.tex
clean::
	rm -f append-fair.tex


# translation into latex

close.tex: close.fig Makefile
	fig2dev -L latex close.fig > close.tex
clean::
	rm -f close.tex


# translation into latex

frontier.tex: frontier.fig Makefile
	fig2dev -L latex frontier.fig > frontier.tex
clean::
	rm -f frontier.tex

