let mk_node k u t =
  { id = k;
    name = u; 
    label = t; 
    bound = ie termsize_norm t;
    norm = termsize_norm t
  } ;;
