let restrict_adjs constraint mapping ks = 
  map (fun adj -> 
    let arcs = 
      it_list (fun arcs arc ->
	let tgt_node = adj_vertex (mapping_adj arc.tgt mapping) in
	let src_bound = (adj_vertex adj).bound in
	if mem arc.tgt ks && 
	  (zero_norm arc.weight || 
	  positive_norm arc.weight && (src_bound || constraint))
	then 
	  (if zero_norm arc.weight then arc else mk_arc arc.tgt norm_one) ::
	  arcs
	else arcs)
	[] (adj_list adj)
    in new_adj (adj_vertex adj) arcs) ;;
