let positive_cycle _ mapping src arc = 
  do_list (fun arc' ->
    if arc'.tgt = src &&
      positive_norm (combine_norms (prefix +) arc.weight arc'.weight) 
    then raise Inconsistent)
    (adj_list (mapping_adj arc.tgt mapping)) ;;
