let rec gather_answers tree = flat_map (get_answers tree) tree.answers.list

and get_answers tree = fun
  (chis, Nothing) -> [ chis ]
| (chis, Just child) -> 
    let phiss = gather_answers child in
    let compose chis phis = map (fun (x,t) -> (x,apply_answer phis t)) chis in
    map (fun phis -> compose chis phis) phiss ;;
