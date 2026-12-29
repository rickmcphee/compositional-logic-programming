  let rec select' = fun
    0 _       -> []
  | m (t::ts) -> (n-m) :: select' (m-1) ts
