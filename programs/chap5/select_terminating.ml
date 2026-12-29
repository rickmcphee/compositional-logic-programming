let rec select_terminating mapping = function
    [] -> Nothing
  | j :: js -> 
      if terminates (mapping_subgoal j mapping) then Just j 
      else select_terminating mapping js ;;
