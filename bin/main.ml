(* TODO: Make this function actually evaluate the source string. In other words, write the entire
   lisp interpreter. *)
let eval source = Ok source

let print_value value = print_endline value
let print_error _err = ()

let eval_and_print line =
  match eval line with
  | Ok result -> print_value result
  | Error err -> print_error err

let rec start_repl () =
  print_string "shopping-lisp> ";
  flush stdout;
  match In_channel.input_line stdin with
  | Some line -> eval_and_print line; start_repl ()
  | None -> ()

let () = start_repl ()
