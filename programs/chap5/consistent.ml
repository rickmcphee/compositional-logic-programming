let consistent mapping = 
  try do_mapping positive_cycle mapping; true with Inconsistent -> false ;;
