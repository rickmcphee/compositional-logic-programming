let rec select_leftmost mapping = function
    [] -> Nothing
  | k :: ks ->
      let u = subgoal_name (mapping_subgoal k mapping) in
      if not find_analysed predicate_database u then Just k
      else select_leftmost mapping ks ;;
