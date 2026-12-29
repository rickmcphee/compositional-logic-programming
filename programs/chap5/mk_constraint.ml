let mk_constraint mapping = 
  let mapping' = copy_mapping mapping in
  let adjs = mapping_subgoal 0 mapping' in
  let ks = map mapping_adj_id adjs in
  do_list (fun adj -> let node = adj_vertex adj in node.bound <- false) adjs;
  restrict_adjs true mapping' ks adjs ;;
