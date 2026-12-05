open! Core
open! Bonsai_term

(** A tiny interactive TUI: a counter that increments every time the user presses space.
    Exists mainly to give the screenshot test (see [test/test_counter.ml]) something with
    a real state transition to capture, not just a static frame. *)

val app
  :  dimensions:Dimensions.t Bonsai.t
  -> Bonsai.graph @ local
  -> view:View.t Bonsai.t * handler:(Event.t -> unit Effect.t) Bonsai.t

val command : Core.Command.t
