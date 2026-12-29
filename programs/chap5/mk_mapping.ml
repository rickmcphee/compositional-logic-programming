let mk_mapping (l,ls) = 
  let adjs = mk_adjs (l :: ls) in
  let kss = map (map mapping_adj_id) adjs in
  new_mapping kss (mk_graph (connect (concat adjs))) ;;
