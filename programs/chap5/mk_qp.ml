let mk_qp k mapping = 
  let subgoal = mapping_subgoal k mapping in
  restrict_adjs false mapping (map mapping_adj_id subgoal) subgoal ;;
