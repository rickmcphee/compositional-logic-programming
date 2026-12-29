let mk_qmpair qp n mapping =
  let mapping' = copy_mapping mapping in
  let (d,r) = (mapping_subgoal 0 mapping', mapping_subgoal n mapping') in
  let ks = concat (map (map mapping_adj_id) [d; r]) in
  let m = list_length d in
  let n = mapping_adj_id (hd r) - m in
  let new_adjs = map (update_id (prefix -) m n) in
  let restrict = restrict_adjs false mapping' ks in
  new_qmpair qp (new_adjs (restrict d)) (new_adjs (restrict r)) ;;
