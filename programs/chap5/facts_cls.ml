let facts_cls =
  let oplus (cls1,cls2) cl = 
    if fact cl then (cl :: cls1, cls2) else (cls1, cl :: cls2) 
  in it_list oplus ([],[]) ;;
