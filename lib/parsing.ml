type expression =
  | Symbol of string
  | Number of int
  | List of expression list

(* OCaml *)

let parse_list tokens =
  let rec go tokens elements =
    match tokens with
    | [] -> Error ()
    | Lexing.ParenRight :: rest -> Ok (elements, rest)
    | _ -> let (expression, rest) = parse_expression tokens in
      go rest (expression :: elements)
  in go tokens []

let parse tokens =
  match tokens with
  | [] -> Error ()
  | first :: rest -> match first with
    | Lexing.Symbol symbol -> Ok (Symbol symbol)
    | Lexing.Number number -> Ok (Number (int_of_string number))
    | Lexing.ParenLeft -> parse_list rest
    | _ -> Error ()
