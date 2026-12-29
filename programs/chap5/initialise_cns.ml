let initialise_cns c = 
  let facts = filter fact (clauses c) in
  let cns = map (fun cl -> mk_constraint (mk_mapping cl)) facts in
  add_cns predicate_database c cns ;;
