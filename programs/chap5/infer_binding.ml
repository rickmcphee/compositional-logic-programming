let infer_binding _ mapping src arc =
  let src_node = adj_vertex (mapping_adj src mapping) 
  and tgt_node = adj_vertex (mapping_adj arc.tgt mapping) in
  if src_node.bound || tgt_node.bound then
    if zero_norm arc.weight then
      (src_node.bound <- true; tgt_node.bound <- true)
    else if positive_norm arc.weight then
      tgt_node.bound <- true ;;
