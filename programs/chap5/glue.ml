let glue mapping = 
  do_list_combine (fun (adj1,adj2) -> 
    let (node1, node2) = (adj_vertex adj1, adj_vertex adj2) in
    insert_arc node1.id (mk_arc node2.id norm_zero) mapping;
    insert_arc node2.id (mk_arc node1.id norm_zero) mapping) ;;
