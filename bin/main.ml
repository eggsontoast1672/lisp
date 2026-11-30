open Shopping_lisp

(* TODO: Make this function actually evaluate the source string. In other words, write the entire
   lisp interpreter. *)
let eval source = Ok (Lexing.tokenize source)

let print_value value =
  let print_token token = print_endline (Lexing.token_to_string token) in
  List.iter print_token value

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
