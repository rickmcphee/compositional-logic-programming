let constraint_analysis c =
  print_string "\tAnalysing "; print_string c; print_string " ...";
  print_flush ();
  let mappings = map (recursive_subgoals c) (find_mappings predicate_database c) in
  let aug_graphs = ref [] and new_cns = ref [] and finished = ref false in
  initialise_cns c;
  new_cns := find_cns predicate_database c;
  while not !finished do
    let pending = stack__new () in
    do_list (push_constraints pending !new_cns) mappings;
    new_cns := [];
    while not empty pending do
      match stack__pop pending with
      	(_,_,_,[]) -> ()
      | (mapping, k, ks, cn :: cns) ->
	  stack__push (copy_mapping mapping, k, ks, cns) pending;
	  merge cn k mapping;
	  if consistent mapping then
	    match ks with
	      [] ->
	      	let new_cn = mk_constraint mapping in
	      	if not empty_cn new_cn && not exists (eq_cn new_cn) 
		    (!new_cns @ find_cns predicate_database c) 
	      	then new_cns := new_cn :: !new_cns
	    | j :: js -> 
	      	let p = subgoal_name (mapping_subgoal j mapping) in
	      	stack__push 
		  (copy_mapping mapping,j,js,find_cns predicate_database p) pending
    done;
    if !new_cns=[] then finished := true else add_cns predicate_database c !new_cns
  done;
  print_string " done"; print_newline () ;;
