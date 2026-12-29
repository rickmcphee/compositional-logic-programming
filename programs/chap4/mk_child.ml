let mk_child (phi,theta,chi) goal =
  let chi' = compose phi (compose theta chi) in
  (map (fun subgoal -> mk_tree chi' (apply phi subgoal.root.label)) goal,
   compose phi theta) ;;
