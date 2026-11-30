(lang dune 3.25)

(name shopping-lisp)

(generate_opam_files true)

(source (github eggsontoast1672/shopping-lisp))
(authors "Paul Zupan <paul.zupan.13@gmail.com>")
(maintainers "Paul Zupan <paul.zupan.13@gmail.com>")
(license LICENSE)
; (documentation https://url/to/documentation)

(package
 (name shopping-lisp)
 (synopsis "A short synopsis")
 (description "A longer description")
 (depends (ocaml (>= "5.4.1")))
 (tags
  ("add topics" "to describe" your project)))

; See the complete stanza docs at https://dune.readthedocs.io/en/stable/reference/dune-project/index.html
