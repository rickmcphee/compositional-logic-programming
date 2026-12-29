let rec add (k :: ks) item trie =
  let u = 
    try assoc k trie with Not_found ->
      let v = mk_node k in
      insert v trie;  v
  in
  if ks = [] then u.data <- Just item else add ks item u.next ;;
