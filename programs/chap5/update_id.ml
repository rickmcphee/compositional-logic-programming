let update_id f m n adj =
  let new_index m' = f m' n in
  let new_node = 
    let node = adj_vertex adj in
    if node.id > m then begin
      let node' = mk_node (new_index node.id) node.name node.label in
      node'.bound <- node.bound;  node'      
    end else node 
  in
  let arcs = map (fun arc -> 
    if arc.tgt > m then mk_arc (new_index arc.tgt) arc.weight else arc)
      (adj_list adj) in
  new_adj new_node arcs ;;
