let terminates subgoal =
  mem (subgoal_ip subgoal) (find_tips predicate_database (subgoal_name subgoal)) ;;
