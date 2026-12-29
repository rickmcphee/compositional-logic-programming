let instances (l,ls) = 
  let xs = nub (flat_map set_of_vars (l::ls)) in
  let phis xs = 
    let ie_term = Const "_ie_" in
    let f x phis = phis @ (map (add (x, Const "_ie_")) phis) in
    list_it f xs [ idsub ]
  in
  map (fun phi -> (apply phi l, map (apply phi) ls)) (phis xs) ;;
