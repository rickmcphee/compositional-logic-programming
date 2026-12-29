let find_ips = find_data (fun data -> data.ips) ;;
let add_ips hashtbl c ips = 
  let data = find hashtbl c in data.ips <- nub (data.ips @ ips) ;;
