let forward_cycle qm =
  let M = qm_mapping qm in
  let positive_arc mapping src tgt =
    exists (fun arc -> arc.tgt = tgt && positive_norm arc.weight)
      (adj_list (mapping_adj src M))
  in
  exists (fun (adj_d,adj_r) ->
    let (node1,node2) = (adj_vertex adj_d, adj_vertex adj_r) in
    positive_arc M node1.id node2.id && not positive_arc M node2.id node1.id)
    (combine (domain M, range M)) ;;
