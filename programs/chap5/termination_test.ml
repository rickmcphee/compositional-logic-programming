let termination_test qp' =
  let qm_domain = hashtbl__new 997 and qm_range = hashtbl__new 997
  and okay = ref true and pending = stack__new () in
  do_list (fun mapping -> push_mapping pending (mapping,qp',[]))
    (generate_mappings qp');
  while not empty pending && !okay do
    let (mapping,qp,ks,selected,cns,ips) = stack__pop pending in
    match selected with
      Nothing -> okay := false
    | Just (k,terminates) ->
      	let subgoal = mapping_subgoal k mapping in
      	let u = subgoal_name subgoal in
 	begin match ips with
	  [] ->
	    if cns <> [] then 
	      let ips = subsuming_ips u subgoal in
	      stack__push (mapping,qp,ks,selected,tl cns,ips) pending

	| _ ->
	    stack__push (copy_mapping mapping,qp,ks,selected,cns,tl ips) pending;
      	    if list_length (k::ks) <> (list_length mapping.subgoals - 1) then
	      let aug_mapping = copy_mapping mapping in
	      try 
	      	if cns <> [] then merge (hd cns) k aug_mapping;
		instantiate (hd ips) k aug_mapping;
	      	push_mapping pending (aug_mapping, qp, k::ks)
	      with Inconsistent -> ()
	end;
      	if not terminates then
	  let new_qm = mk_qmpair qp k mapping in
	  match generate_qm pending qm_domain qm_range new_qm with
	    Nothing -> ()
	  | Just qm -> okay := compose_all_qms qm_domain qm_range qm
  done;
  !okay ;;
