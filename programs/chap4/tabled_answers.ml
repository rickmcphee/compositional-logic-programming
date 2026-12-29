let tabled_answers tree xs = 
  let mk_sub xs chis =
    list_it unify__add (combine (xs, map snd chis)) idsub 
  in
  map (mk_sub xs) (fresh (gather_answers tree)) ;;
