let merge subgoal k mapping =
  let subgoal' = mapping_subgoal k mapping in
  let new_ids = 
    zipWith (fun (adj1,adj2) -> (mapping_adj_id adj1, mapping_adj_id adj2))
      (subgoal,subgoal')
  in
  do_list_combine (merge_adj mapping new_ids) (subgoal,subgoal');
  infer_arcs mapping; infer_bindings mapping ;;
