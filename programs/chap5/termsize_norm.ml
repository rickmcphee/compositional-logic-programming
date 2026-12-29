let termsize_norm t = 
  let rec normify (e :: es) =
    (match e with Const c -> ("",list_length es) | Var x -> (x,1)) ::
    flat_map (fun e -> normify (spine e)) es
  in
  mk_norm (normify (spine t)) ;;
