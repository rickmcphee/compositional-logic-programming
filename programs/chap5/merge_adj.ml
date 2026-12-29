let merge_adj mapping new_ids (adj1,adj2) =
  let (node1, node2) = (adj_vertex adj1, adj_vertex adj2) in
  node2.bound <- node2.bound || node1.bound;
  do_list (fun arc -> 
    let arc' = mk_arc (assoc arc.tgt new_ids) arc.weight in
    insert_arc (mapping_adj_id adj2) arc' mapping) 
    (adj_list adj1) ;;
