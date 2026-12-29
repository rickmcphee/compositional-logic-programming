let check_variant qm = 
  if eq_qp (qm_query qm) (mk_qp 1 (qm_mapping qm)) then 
    let qm' = copy_qmpair qm in
    let M' = qm_mapping qm' in
    glue M' (domain M', range M');
    infer_arcs M';
    if forward_cycle qm' then qm else raise (Non_termination qm)
  else qm ;;
