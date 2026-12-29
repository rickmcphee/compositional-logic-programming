type ('a, 'b) node =
    { mutable key : 'a;
      mutable data : 'b maybe;
      mutable next : ('a, 'b) trie }

and ('a, 'b) trie = 
    { mutable trie : ('a, 'b) node list } ;;
