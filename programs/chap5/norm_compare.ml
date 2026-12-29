let zero_norm = prefix = norm_zero ;;
let integer_norm = fun [ "",_ ] -> true | ns -> zero_norm ns ;;

let cmp_norm cmp ns =
  not zero_norm ns && for_all (fun (s,n) -> cmp n 0) ns && 
  exists (fun ("",_) -> true | _ -> false) ns ;;

let positive_norm = cmp_norm (prefix >)
and negative_norm = cmp_norm (prefix <) ;;
