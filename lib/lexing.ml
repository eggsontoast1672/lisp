type token =
  | ParenLeft
  | ParenRight
  | Symbol of string
  | Number of string
  | Unexpected of char

let token_to_string = function
  | ParenLeft -> "'('"
  | ParenRight -> "')'"
  | Symbol symbol -> "<symbol '" ^ symbol ^ "'>"
  | Number number -> "<number '" ^ number ^ "'>"
  | Unexpected c -> "error: unexpected character '" ^ String.of_char c ^ "'"

let is_ident_start c =
  let extended_ident_chars = "!$%&*+-./:<=>?@^_~" in
  Char.Ascii.is_letter c || String.contains extended_ident_chars c

let is_ident_char c = is_ident_start c || Char.Ascii.is_digit c

(* TODO: I feel, in my bones, that this is not the best way to write this function. I feel the same
   way about the function below this one as well. Maybe this is something to revisit. *)
let tokenize_symbol first rest =
  let (symbol_rest, source_rest) = String.cut_first_while is_ident_char rest in
  (Some (Symbol (String.of_char first ^ symbol_rest)), source_rest)

let tokenize_number first rest =
  let (number_rest, source_rest) = String.cut_first_while Char.Ascii.is_digit rest in
  (Some (Number (String.of_char first ^ number_rest)), source_rest)

(** Extract the next token from the source code. *)
let tokenize_next source =
  (* TODO: Using String.trim here does the unnecessary work of stripping the whitespace from the
     rear of the string. However, the standard library does not contain a function for trimming only
     the front, so it would need to be hand-written. *)
  (* TODO: Using cut_first followed by a combination of is_empty and get is probably redundant. *)
  let (first, rest) = String.cut_first 1 (String.trim source) in
  if String.is_empty first then (None, rest) else
  match String.get first 0 with
  | '(' -> (Some ParenLeft, rest)
  | ')' -> (Some ParenRight, rest)
  | c when is_ident_start c -> tokenize_symbol c rest
  | c when Char.Ascii.is_digit c -> tokenize_number c rest
  | c -> (Some (Unexpected c), rest)

(** Convert a string of source code into tokens. *)
let rec tokenize source =
  match tokenize_next source with
  | (Some token, rest) -> token :: tokenize rest
  | (None, _) -> []
