let recursive_subgoals c mapping =
  let (js_ks,_) =
    it_list (fun ((js,ks),n) subgoal ->
      if c = subgoal_name (mapping_subgoal n mapping)
      then ((n::js,ks), n+1)
      else ((js,n::ks), n+1))  (([],[]),1) (tl mapping.subgoals)
  in
  (mapping, js_ks) ;;
