let compose_qm qm qm' =
  let (qm,qm') = (copy_qmpair qm, copy_qmpair qm') in
  let mapping = compose_mappings (qm_mapping qm) (qm_mapping qm') in
  if consistent mapping then 
    mk_qmpair (qm_query qm) 3 mapping
  else raise Inconsistent ;;
