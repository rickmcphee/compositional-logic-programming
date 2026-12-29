
srcfile  = ${HOME}/OUCL/logic/tabled/thesis/thesis.ml
srcdir   = ${HOME}/OUCL/logic/tabled/thesis/src

all : table.mli flatten.ml trie.ml new-trie.ml mk_node.ml insert.ml          \
	trie-add.ml assoc.ml trie-find.ml table.ml                           \
	sprout.ml traverse.ml                                                \
	apply_answer.ml gather_answers.ml insert_answer.ml tabled_answers.ml \
	mk_child.ml return_answers.ml update_spine.ml

table.mli : $(srcdir)/table.mli
	select 5 10 $(srcdir)/table.mli table.mli
flatten.ml : $(srcdir)/table.ml
	select 7 9 $(srcdir)/table.ml flatten.ml
table.ml :  $(srcdir)/table.ml
	select 11 16 $(srcdir)/table.ml table.ml
trie.ml : $(srcdir)/trie.mli
	select 4 10 $(srcdir)/trie.mli trie.ml
new-trie.ml : $(srcdir)/trie.ml
	select 5 5 $(srcdir)/trie.ml new-trie.ml
mk_node.ml : $(srcdir)/trie.ml
	select 7 7 $(srcdir)/trie.ml mk_node.ml
assoc.ml : $(srcdir)/trie.ml
	select 9 14 $(srcdir)/trie.ml assoc.ml
insert.ml : $(srcdir)/trie.ml
	select 16 16 $(srcdir)/trie.ml insert.ml
trie-add.ml : $(srcdir)/trie.ml
	select 18 24 $(srcdir)/trie.ml trie-add.ml
trie-find.ml : $(srcdir)/trie.ml
	select 26 32 $(srcdir)/trie.ml trie-find.ml

sprout.ml :  $(srcdir)/tree.ml
	select 37 40 $(srcdir)/tree.ml sprout.ml

apply_answer.ml :  $(srcfile)
	select 71 74 $(srcfile) apply_answer.ml
gather_answers.ml :  $(srcfile)
	select 82 89 $(srcfile) gather_answers.ml
insert_answer.ml :  $(srcfile)
	select 92 98 $(srcfile) insert_answer.ml
tabled_answers.ml :  $(srcfile)
	select 101 105 $(srcfile) tabled_answers.ml
mk_child.ml :  $(srcfile)
	select 108 111 $(srcfile) mk_child.ml
return_answers.ml :  $(srcfile)
	select 113 122 $(srcfile) return_answers.ml
update_spine.ml :  $(srcfile)
	select 124 130 $(srcfile) update_spine.ml

traverse.ml :  $(srcfile)
	select 149 172 $(srcfile) traverse.ml
