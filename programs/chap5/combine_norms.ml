let combine_norms f ms ns = 
  let combine ms (s,n) = 
    try let m = assoc s ms in m := f !m n; ms with 
      Not_found -> (s,ref (f 0 n)) :: ms
  in
  let add_ref = map (fun (s,n) -> (s,ref n)) in
  let del_ref = map (fun (s,ref n) -> (s,n)) in
  let rem_zeros = filter (fun (_,0) -> false | _ -> true) in
  rem_zeros (del_ref (it_list combine (add_ref ms) ns)) ;;
