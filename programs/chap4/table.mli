type 'a t ;;

value new : unit -> 'a t
and clear : 'a t -> unit
and add : term -> 'a -> 'a t -> unit
and find : term -> 'a t -> 'a ;;
