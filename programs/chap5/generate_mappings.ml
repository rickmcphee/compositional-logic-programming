let generate_mappings qp = 
  flat_map (fun mapping -> 
    let mapping' = copy_mapping mapping in
    try merge qp 0 mapping'; [ mapping' ] with Inconsistent -> [])
    (find_mappings predicate_database (subgoal_name qp)) ;;
