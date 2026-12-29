let sprout forest =
  match children forest with
    ([forest'] ,_) :: _ -> forest.spine <- forest'.spine @ forest.spine
  | _ -> () ;;
