let rec find (k :: ks) trie =
  let u = assoc k trie in
  if ks = [] then
    match u.data with
      Nothing -> raise Not_found
    | Just item -> item
  else find ks u.next ;;
