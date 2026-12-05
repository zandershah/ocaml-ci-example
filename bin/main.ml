open Core

let command =
  Command.basic
    ~summary:"Add two integers"
    (let%map_open.Command a = anon ("A" %: int)
     and b = anon ("B" %: int) in
     fun () -> printf "%d\n" (Mathlib.add a b))
;;

let () = Command_unix.run command
