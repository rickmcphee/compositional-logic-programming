let push_constraints stack new_cns = function
    (mapping, ([],k :: ks)) -> 
      let u = subgoal_name (mapping_subgoal k mapping) in
      stack__push 
	(copy_mapping mapping,k,ks,find_cns predicate_database u) stack
  | (mapping, (js,ks)) ->
      do_list (fun j -> 
	stack__push (copy_mapping mapping,j,except j (js@ks),new_cns) stack) 
	js ;;
