let compose_mappings M1 M2 =
  let n = list_length (mapping_adjs M1) in
  let update_adj = update_id (prefix +) (-1) n in
  let adjss = map (map (fun k -> update_adj (mapping_adj k M2))) M2.subgoals in
  let kss = M1.subgoals @ map (map mapping_adj_id) adjss in
  let M = new_mapping kss (mk_graph (mapping_adjs M1 @ concat adjss)) in
  glue M (mapping_subgoal 1 M, mapping_subgoal 2 M);
  infer_arcs M; infer_bindings M; M ;;
