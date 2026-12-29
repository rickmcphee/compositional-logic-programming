let composable qm1 qm2 = 
  eq_qp (mk_qp 1 (qm_mapping qm1)) (qm_query qm2) ;;
