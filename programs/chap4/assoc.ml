let assoc p { trie = vs } = 
  let rec assoc' p = function
      [] -> raise Not_found
    | u :: us -> if p = u.key then u else assoc' p us
  in 
  assoc' p vs ;;
