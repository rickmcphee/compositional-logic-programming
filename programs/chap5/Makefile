############################################################################
## Local variables
############################################################################

src    = ${HOME}/OUCL/logic/prioritised/thesis/src
select = ${HOME}/OUCL/logic/tools/select


# The order follows that of which the implementation is presented 
# in the thesis

modules = norm instantiation database graph mapping constraint qmpair      \
          termination

############################################################################
## Targets
############################################################################

all : 	$(modules)


############################################################################
## Functions from $(src)/norm.ml
############################################################################

norm : $(src)/norm.ml
	$(select) 13 13 $(src)/norm.ml norm_type.ml;                       \
	$(select) 44 44 $(src)/norm.ml norm_constants.ml;                  \
	$(select) 34 42 $(src)/norm.ml combine_norms.ml;                   \
	$(select) 46 46 $(src)/norm.ml mk_norm.ml;                         \
	$(select) 48 56 $(src)/norm.ml norm_compare.ml;                    \
	$(select) 65 70 $(src)/norm.ml termsize_norm.ml;                   \
	$(select) 75 75 $(src)/norm.ml ie.ml;                              \
	$(select) 18 20 $(src)/norm.ml subsumes.ml;                        \
	$(select) 77 77 $(src)/norm.ml alpha.ml

############################################################################
## Functions from $(src)/instantiation.ml
############################################################################

instantiation : $(src)/instantiation.ml
	$(select) 10 10 $(src)/instantiation.ml abs_term.ml;               \
	$(select) 13 20 $(src)/instantiation.ml instances.ml;              \
	$(select) 11 11 $(src)/instantiation.ml abs_clause.ml;             \
	$(select) 31 31 $(src)/instantiation.ml abstract_cl.ml;            \
	$(select) 22 25 $(src)/instantiation.ml facts_cls.ml;              \
	$(select) 27 29 $(src)/instantiation.ml analyse.ml;                \
	$(select) 33 46 $(src)/instantiation.ml instantiation_analysis.ml

############################################################################
## Functions from $(src)/database.ml
############################################################################

database : $(src)/database.ml
	$(select) 12 12 $(src)/database.ml predicate_database.ml;          \
	$(select) 23 25 $(src)/database.ml ips_access.ml

############################################################################
## Functions from $(src)/graph.ml
############################################################################

graph : $(src)/graph.ml
	$(select) 6  6  $(src)/graph.ml mk_arc.ml;                         \
	$(select) 11 11 $(src)/graph.ml adj_type.ml;                       \
	$(select) 13 13 $(src)/graph.ml adj_access.ml;                     \
	$(select) 21 21 $(src)/graph.ml graph_type.ml;                     \
	$(select) 23 25 $(src)/graph.ml mk_graph.ml

############################################################################
## Functions from $(src)/mapping.ml
############################################################################

mapping : $(src)/mapping.ml
	$(select) 12 18 $(src)/mapping.ml mk_node.ml;                      \
	$(select) 33 35 $(src)/mapping.ml mapping_access.ml;               \
	$(select) 46 49 $(src)/mapping.ml l2adjs.ml;                       \
	$(select) 63 66 $(src)/mapping.ml mk_adjs.ml;                      \
	$(select) 51 61 $(src)/mapping.ml connect.ml;                      \
	$(select) 68 71 $(src)/mapping.ml mk_mapping.ml;                   \
	$(select) 106 110 $(src)/mapping.ml insert_arc.ml;                 \
	$(select) 112 123 $(src)/mapping.ml do_mapping.ml;                 \
	$(select) 125 134 $(src)/mapping.ml infer_arc.ml;                  \
	$(select) 136 136 $(src)/mapping.ml infer_arcs.ml;                 \
	$(select) 138 145 $(src)/mapping.ml infer_binding.ml;              \
	$(select) 147 147 $(src)/mapping.ml infer_bindings.ml;             \
	$(select) 149 152 $(src)/mapping.ml instantiate.ml;                \
	$(select) 154 159 $(src)/mapping.ml positive_cycle.ml;             \
	$(select) 161 162 $(src)/mapping.ml consistent.ml

############################################################################
## Functions from $(src)/constraint.ml
############################################################################

constraint : $(src)/constraint.ml
	$(select) 11 25 $(src)/constraint.ml restrict_adjs.ml;             \
	$(select) 48 54 $(src)/constraint.ml merge_adj.ml;                 \
	$(select) 57 64 $(src)/constraint.ml merge.ml;                     \
	$(select) 27 32 $(src)/constraint.ml mk_constraint.ml;             \
	$(select) 67 74 $(src)/constraint.ml recursive_subgoals.ml;        \
	$(select) 76 79 $(src)/constraint.ml initialise_cns.ml;            \
	$(select) 81 89 $(src)/constraint.ml push_constraints.ml;          \
	$(select) 93 124 $(src)/constraint.ml constraint_analysis.ml

############################################################################
## Functions from $(src)/qmpair.ml
############################################################################

qmpair : $(src)/qmpair.ml
	$(select) 15 17 $(src)/qmpair.ml mk_qp.ml;                         \
	$(select) 27 28 $(src)/qmpair.ml qmpair_access.ml;                 \
	$(select) 49 57 $(src)/qmpair.ml mk_qmpair.ml;                     \
	$(select) 35 47 $(src)/qmpair.ml update_id.ml;                     \
	$(select) 76 77 $(src)/qmpair.ml composable.ml;                    \
	$(select) 79 83 $(src)/qmpair.ml glue.ml;                          \
	$(select) 85 92 $(src)/qmpair.ml compose_mappings.ml;              \
	$(select) 94 99 $(src)/qmpair.ml compose_qm.ml;                    \
	$(select) 112 119 $(src)/qmpair.ml check_variant.ml;               \
	$(select) 101 110 $(src)/qmpair.ml forward_cycle.ml

############################################################################
## Functions from $(src)/termination.ml
############################################################################

termination : $(src)/termination.ml
	$(select) 98 102 $(src)/termination.ml generate_mappings.ml;       \
	$(select) 39 40 $(src)/termination.ml terminates.ml;               \
	$(select) 42 46 $(src)/termination.ml select_terminating.ml;       \
	$(select) 48 53 $(src)/termination.ml select_leftmost.ml;          \
	$(select) 55 62 $(src)/termination.ml select_subgoal.ml;           \
	$(select) 88 96 $(src)/termination.ml push_mapping.ml;             \
	$(select) 104 114 $(src)/termination.ml generate_qm.ml;            \
	$(select) 116 141 $(src)/termination.ml compose_all_qms.ml;        \
	$(select) 146 180 $(src)/termination.ml termination_test.ml


############################################################################
## Clean
############################################################################

clean :
	rm -f *.ml
