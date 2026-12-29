let compose_all_qms qm_domain qm_range qm1 =
  let new_qms = stack__new () and okay = ref true in
  stack__push qm1 new_qms;
  while not empty new_qms && !okay do
    let qm2 = stack__pop new_qms and pending = stack__new () in
    stack__push ([qm2], find_qp qm_domain (mk_qp 1 (qm_mapping qm2))) pending;
    stack__push (find_qp qm_range (qm_query qm2), [qm2]) pending;
    while not empty pending && !okay do
      match stack__pop pending with
      	([],_) -> ()
      | (_,[]) -> ()
      | (qm :: qms, qm' :: qms') ->
	  stack__push (if qms = [] then ([qm],qms') else (qms,[qm'])) pending;
	  if composable qm qm' then
    	    try 
	      let new_qm = check_variant (compose_qm qm qm') in
	      if not mem_qm qm_domain new_qm then begin
	      	add_qm qm_domain qm_range new_qm;
	      	stack__push new_qm new_qms;
	      end
	    with 
	      Inconsistent -> ()
	    | (Non_termination qm) -> okay := false;
    done
  done;
  !okay ;;
