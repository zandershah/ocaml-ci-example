open! Core
open Bonsai_test
open Bonsai_term

let%expect_test "counter starts at zero, increments on space" =
  let handle =
    Bonsai_term_test.create_handle
      ~initial_dimensions:{ Dimensions.width = 40; height = 5 }
      Bonsai_tui_counter.Counter.app
  in
  Handle.show handle;
  [%expect
    {|
    ┌────────────────────────────────────────┐
    │                                        │
    │                                        │
    │  Count: 0 (press space to increment)   │
    │                                        │
    └────────────────────────────────────────┘
    |}];
  Bonsai_term_test.send_event handle (Key_press { key = ASCII ' '; mods = [] });
  Handle.show handle;
  [%expect
    {|
    ┌────────────────────────────────────────┐
    │                                        │
    │                                        │
    │  Count: 1 (press space to increment)   │
    │                                        │
    └────────────────────────────────────────┘
    |}]
;;
