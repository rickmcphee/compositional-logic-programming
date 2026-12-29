#
# TransFig makefile
#

all: add1.tex add2.tex old-tree.tex path-old.tex path-sld.tex spine.tex 

# translation into latex

add1.tex: add1.fig Makefile
	fig2dev -L latex add1.fig > add1.tex
clean::
	rm -f add1.tex


# translation into latex

add2.tex: add2.fig Makefile
	fig2dev -L latex add2.fig > add2.tex
clean::
	rm -f add2.tex


# translation into latex

old-tree.tex: old-tree.fig Makefile
	fig2dev -L latex old-tree.fig > old-tree.tex
clean::
	rm -f old-tree.tex


# translation into latex

path-old.tex: path-old.fig Makefile
	fig2dev -L latex path-old.fig > path-old.tex
clean::
	rm -f path-old.tex


# translation into latex

path-sld.tex: path-sld.fig Makefile
	fig2dev -L latex path-sld.fig > path-sld.tex
clean::
	rm -f path-sld.tex


# translation into latex

spine.tex: spine.fig Makefile
	fig2dev -L latex spine.fig > spine.tex
clean::
	rm -f spine.tex

