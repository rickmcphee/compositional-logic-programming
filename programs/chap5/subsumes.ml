let subsumes ip ip' = 
  let subsume = fun (false, true) -> false | _ -> true in
  for_all subsume (combine (ip,ip')) ;;
