let push_mapping stack (mapping,qp,ks) =
  match select_subgoal (mapping,ks) with
    Nothing -> stack__push (copy_mapping mapping,qp,ks,Nothing,[],[]) stack
  | (Just (k,terminates)) as selected ->
      let subgoal = mapping_subgoal k mapping in
      let u = subgoal_name subgoal in
      let ips = subsuming_ips u subgoal in
      let cns = find_cns predicate_database u in
      stack__push (copy_mapping mapping,qp,ks,selected,cns,ips) stack ;;
