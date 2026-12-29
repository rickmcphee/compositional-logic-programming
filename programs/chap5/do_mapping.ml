let do_mapping f mapping =
  do_list (fun root ->     
    let pending = ref (adj_list root)
    and visited = ref [mapping_adj_id root] in
    while !pending <> [] do 
      let arc = hd !pending in
      pending := tl !pending;
      if not mem arc.tgt !visited then begin
	visited := arc.tgt :: !visited;
      	f pending mapping (mapping_adj_id root) arc
      end
    done)  (mapping_adjs mapping) ;;
