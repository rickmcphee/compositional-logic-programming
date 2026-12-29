let alpha norm t = let (Const p :: es) = spine t in (p, map (ie norm) es) ;;
