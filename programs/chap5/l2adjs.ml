let l2adjs n l =
  let (e :: es) = spine l in
  fst (list_it (fun e' (adjs,i) -> (mk_adj (mk_node i e e') :: adjs, i - 1))
	 es ([], n + list_length es - 1)) ;;
