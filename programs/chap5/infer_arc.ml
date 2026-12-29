let infer_arc pending mapping src arc =
  do_list (fun arc' -> 
    if arc'.tgt <> src then
      let ns = combine_norms (prefix +) arc.weight arc'.weight in
      let new_arc = mk_arc arc'.tgt ns in
      let unlabelled_arc = positive_norm arc.weight || positive_norm arc'.weight in
      if (zero_norm ns && not unlabelled_arc) || positive_norm ns then 
	insert_arc src new_arc mapping)
    (adj_list (mapping_adj arc.tgt mapping));
  pending := adj_list (mapping_adj src mapping) ;;
