let connect adjs =
  let visit adjs adj =
    new_adj (adj_vertex adj)
      (flat_map (fun adj' -> 
	let (w,v) = (adj_vertex adj, adj_vertex adj') in
      	let ns = combine_norms (prefix -) w.norm v.norm	in
      	if mapping_adj_id adj' <> mapping_adj_id adj && accept_norm ns 
      	then [ mk_arc v.id ns ] else [])
	 adjs)
  in
  map (visit adjs) adjs;;
