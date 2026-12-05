let%expect_test "add positives" =
  Printf.printf "%d" (Mathlib.add 2 3);
  [%expect {| 5 |}]
;;

let%expect_test "add with a negative" =
  Printf.printf "%d" (Mathlib.add (-1) 1);
  [%expect {| 0 |}]
;;
