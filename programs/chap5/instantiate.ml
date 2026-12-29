let instantiate ip k mapping =
  let instantiate_node = fun (true, node) -> node.bound <- true | _ -> () in
  let nodes = map adj_vertex (mapping_subgoal k mapping) in
  do_list_combine instantiate_node (ip, nodes);  infer_bindings mapping ;;
