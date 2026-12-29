let insert_answer phi tree =
  let l = variant (apply phi tree.label) in
  try not table__find l tree.answers.set with Not_found ->
    table__add l true tree.answers.set; 
    tree.answers.list <- 
       (map (fun x -> (x, apply phi (Var x))) tree.vars, Nothing) :: tree.answers.list;
    true ;;
