type 'a t == (term * int, 'a) trie ;;

let new = trie__new
and clear tbl = tbl.trie <- []
and add l = trie__add (flatten 0 l)
and find l = trie__find (flatten 0 l) ;;
