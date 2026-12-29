let return_answers completed_tree = function
    Nothing -> ()
  | Just (forest, (i,_)) ->
      let tree = hd forest.spine in
      let (goal,theta) :: chrn = tree.children in
      let (subgoal,goal') = (nth_list (i-1) goal, drop_nth (i-1) goal) in
      let phis = tabled_answers completed_tree (set_of_vars subgoal.root.label) in
      tree.children <- 
	 map (fun phi -> mk_child (phi,theta,tree.answer) goal') phis  @ chrn;
      sprout forest ;;
