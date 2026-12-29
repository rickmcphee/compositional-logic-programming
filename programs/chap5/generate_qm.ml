let generate_qm stack qm_domain qm_range qm =
  if mem_qm qm_domain qm then begin
    Nothing
  end else
    let new_qp = mk_qp 1 (qm_mapping qm) in
    add_qm qm_domain qm_range qm;
    if not mem_qp qm_domain new_qp then begin
      do_list (fun mapping -> push_mapping stack (mapping,new_qp,[]))  
	(generate_mappings new_qp);
    end;
    Just qm ;;
