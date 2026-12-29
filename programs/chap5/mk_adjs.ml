let mk_adjs ls = 
  fst (it_list (fun (adjss,n) l -> 
    let adjs = l2adjs n l in (adjss @ [adjs], n + (list_length adjs)))
	 ([],0) ls) ;;
