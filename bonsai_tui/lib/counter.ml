open! Core
open! Bonsai_term
open Bonsai.Let_syntax

let app ~(dimensions : Dimensions.t Bonsai.t) (local_ graph)
  : view:View.t Bonsai.t * handler:(Event.t -> unit Effect.t) Bonsai.t
  =
  let count, set_count = Bonsai.state 0 graph in
  let view =
    let%arr dimensions and count in
    View.center
      ~within:dimensions
      (View.text (sprintf "Count: %d (press space to increment)" count))
  in
  let handler =
    let%arr count and set_count in
    fun (event : Event.t) ->
      match event with
      | Key_press { key = ASCII ' '; _ } -> set_count (count + 1)
      | _ -> Effect.Ignore
  in
  ~view, ~handler
;;

let command =
  Async.Command.async_or_error
    ~summary:"A counter TUI - press space to increment"
    (let%map_open.Command () = return () in
     fun () -> Bonsai_term.start app)
;;
