let instantiation_analysis norm c =
  let (facts,cls) = facts_cls (flat_map instances (clauses c)) in
  let abs_facts = map (abstract_cl norm) facts
  and abs_cls   = map (abstract_cl norm) cls in
  let (cls',pending) = (ref abs_cls,ref abs_cls) in
  add_ips predicate_database c (flat_map analyse abs_facts);
  while !pending <> [] do
    match analyse (hd !pending) with
      [] -> pending := tl !pending
    | [ip] -> 
	add_ips predicate_database c [ip];
	cls' := exceptq (hd !pending) !cls'; 
	pending := !cls'
  done ;;
