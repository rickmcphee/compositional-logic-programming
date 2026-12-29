let select_subgoal (mapping,ks) =
  let js = subtract (enum 1 (list_length mapping.subgoals - 1)) ks in
  match select_terminating mapping js with
    Just k -> Just (k,true)
  | Nothing -> 
      match select_leftmost mapping js with
      	Nothing -> Nothing
      |	Just k -> Just (k,false) ;;
