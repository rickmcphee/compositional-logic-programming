let mk_trie k = 
  let node = { key = k; data = Nothing ; next = new () } in
  { trie = [node] } ;;
