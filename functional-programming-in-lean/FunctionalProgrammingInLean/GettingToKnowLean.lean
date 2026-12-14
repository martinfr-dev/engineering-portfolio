/-!
# Chapter 1: Getting to Know Lean

https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/
-/

/-! ## Evaluating Expressions

https://lean-lang.org/functional_programming_in_lean/Getting-to-Know-Lean/Evaluating-Expressions/
-/

#eval 1 + 2

#eval 1 + 2 * 5

#eval String.append "Hello, " "Lean!"

#eval String.append "great " (String.append "oak " "tree")

#eval String.append "it is " (if 1 > 2 then "yes" else "no")

/-! ### Exercises -/

#eval 42 + 19

#eval String.append "A" (String.append "B" "C")

#eval String.append (String.append "A" "B") "C"

/-- Both groupings give `"ABC"`. `decide` evaluates both sides and compares them. -/
example : String.append "A" (String.append "B" "C") = String.append (String.append "A" "B") "C" := by
  decide

/-- The same holds for any three strings, because `String.append` is associative. -/
theorem string_append_assoc (a b c : String) :
    String.append a (String.append b c) = String.append (String.append a b) c :=
  String.append_assoc.symm

#eval if 3 == 3 then 5 else 7

#eval if 3 == 4 then "equal" else "not equal"
