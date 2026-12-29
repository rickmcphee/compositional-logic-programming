let rec flatten n = function
    App (e1,e2) -> flatten (n+1) e1 @ flatten 0 e2
  | e -> [e,n] ;;
