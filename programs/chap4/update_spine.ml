let update_spine forest =
  let (child, tree) = (nth_list 0 forest.spine, nth_list 1 forest.spine) in 
  let ([ _ ],theta) :: chrn = tree.children in
  let thetas = map (fun x -> (x, apply theta (Var x))) (set_of_vars tree.label) in
  forest.spine <- tl forest.spine;
  tree.answers.list <- (thetas, Just child) :: tree.answers.list;
  tree.children <- chrn ;;
