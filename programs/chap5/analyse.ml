let analyse ((c,ip),ips) = 
  if for_all (fun (c',ip') -> mem ip' (find_ips predicate_database c')) ips
  then [ip] else [] ;;
