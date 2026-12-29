let traverse path root active_table =
  let traverse' path active_table =
    let current = ref (fst (peek path)) and found = ref false in
    while not !found do
      let (forest, (i,n)) = stack__pop path in
      let n' = list_length (current_goal forest) in
      if n = 0 then found := true
      else if n <> n' then stack__push (forest, (0,n')) path
      else if i < n then begin
      	let child = nth_list i (current_goal forest) in
      	let l = variant child.root.label in
      	push (forest, (i+1,n)) path;
      	try table__find l active_table; () with Not_found ->
	  table__add l true active_table; 
      	  push (child, (0,list_length (current_goal child))) path
      end;
      current := forest
    done;
    ( (if empty path then Nothing else Just (peek path)), !current)
  in
  try traverse' path active_table with Empty ->
    table__clear active_table; 
    stack__push (root, (0, list_length (current_goal root))) path;
    traverse' path active_table ;;
