let rec apply_answer chis = function
    Const c -> Const c
  | App (f,g) -> App (apply_answer chis f, apply_answer chis g)
  | Var x -> try assoc x chis with Not_found -> Var x ;;
