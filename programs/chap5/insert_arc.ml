let insert_arc k arc mapping =
  let adj = mapping_adj k mapping in
  let duplicate_arc = exists (fun arc' -> arc.tgt = arc'.tgt) (adj_list adj) in
  if not exists (fun arc' -> arc.tgt = arc'.tgt) (adj_list adj) then
    update_adj k (mapping.adjs) (new_adj (adj_vertex adj) (arc::adj_list adj)) ;;
