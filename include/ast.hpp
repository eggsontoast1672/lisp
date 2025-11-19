#pragma once

#include <forward_list>
#include <string>
#include <variant>

namespace lisp {

// Represents a piece of lisp data or code. It felt right to call it LispValue
// instead of just Value since when talking about it, it seems more natural to
// say lisp at the beginning.
// Since Lisp values are recursive, this type needs to be forward-declared.
struct LispValue;

// Represents an integer literal. Integers are signed and take up 64 bits.
struct IntegerLiteral {
  int64_t value;
};

// Represents a floating point literal. This interpreter supports 64-bit
// floating point numbers.
struct FloatLiteral {
  double value;
};

// Represents a lisp string literal.
struct StringLiteral {
  std::string value;
};

// Represents a symbol. Symbols in Lisp are like identifiers in other languages.
// They can contain almost any character, as long as it is not syntax used for
// another part of the language (e.g. parentheses).
struct Symbol {
  std::string value;
};

// Represents a list, the most fundamental data type in Lisp. Lists represent
// both data and code, which is what makes the language so unique. Under the
// hood, lists are singly linked lists.
struct List {
  std::forward_list<LispValue> values;
};

struct LispValue {
  std::variant<IntegerLiteral, FloatLiteral, StringLiteral, Symbol, List> value;
};

} // namespace lisp
