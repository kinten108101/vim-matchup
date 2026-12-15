((if_expression
   "if" @open.if
   (then_clause
     "then" @mid.if.2)) @scope.if
 (#not-has-parent? @scope.if else_clause))

(else_clause
  "else" @mid.if.1
  (if_expression
    "if" @mid.if.2
    (then_clause
      "then" @mid.if.2))?)

(parenthesized_expression
  "begin" @open.begin
  "end" @close.begin) @scope.begin

(module_definition
  (module_binding
    (structure
      "struct" @open.class
      "end" @close.class))) @scope.class

(module_type_definition
    (signature
      "sig" @open.sig
      "end" @close.sig)
) @scope.sig

(module_type_definition
	"module" @open.moduletypedef
	"type" @open.moduletypedef
	"=" @mid.moduletypedef
) @scope.moduletypedef

(module_definition
	"module" @open.moduledef
  (module_binding
		"=" @mid.moduledef.0
	)
) @scope.moduledef

(for_expression
  "for" @open.loop
  ("to")? @mid.loop.1
  ("downto")? @mid.loop.1
  (do_clause
    "do" @mid.loop.2
    "done" @close.loop)) @scope.loop

(while_expression
  "while" @open.loop
  (do_clause
    "do" @mid.loop.1
    "done" @close.loop)) @scope.loop

(match_expression
  "match" @open.case
  "with" @mid.case.1
  ("|" @mid.case.2)?) @scope.case

(try_expression
  "try" @open.try
  "with" @mid.try.1) @scope.try

;; new

(function_expression
  "function" @open.case
  "|" @mid.case) @scope.case

(compilation_unit
	(value_definition
		"let" @open.case
		("rec" @open.case)?
		(let_binding
			"=" @mid.case.1)
		("and" @mid.case.2)?) @scope.case)

(structure
	(value_definition
		"let" @open.case
		("rec" @open.case)?
		(let_binding
			"=" @mid.case.1)
		("and" @mid.case.2)?) @scope.case)

(type_definition
 	"type" @open.tcase
  (type_binding
		"=" @mid.tcase.1
		body:
		(variant_declaration
			"|" @mid.tcase.2)
		)) @scope.tcase

(type_definition
 	"type" @open.tcase
  (type_binding
		"=" @mid.tcase.1
		)) @scope.tcase

(type_definition
 	"type" @open.tcase
  (type_binding
		"+=" @mid.tcase.1
		body: (variant_declaration
			"|" @mid.tcase.2)
		)) @scope.tcase

(type_definition
 	"type" @open.tcase
  (type_binding
		"+=" @mid.tcase.1
		)) @scope.tcase

(let_expression
	(value_definition
		"let" @open.letx
		("rec" @open.letx)?
		(let_binding
			"=" @mid.letx.1)
		("and" @mid.letx.2)?) "in" @close.letx) @scope.letx

(let_expression
	(value_definition
		(let_operator) @open.letx
		(let_binding
			"=" @mid.letx.1)
		("and" @mid.letx.2)?) "in" @close.letx) @scope.letx

(let_open_expression
	"let" @open.letx
	"in" @close.letx) @scope.letx

(metaocaml_bracket_expression
	".<" @open.bracket
	">." @close.bracket) @scope.bracket

(metaocaml_escape_expression
	".~(" @open.esc
	")" @close.esc
	) @scope.esc

(value_specification
	"val" @open.valuespec
	":" @mid.valuespec
	) @scope.valuespec

(fun_expression
	"fun" @open.fun
	"->" @mid.fun
	) @scope.fun

(object_expression
	"object" @open.object
	"end" @close.object) @scope.object

(class_definition
	"class" @open.class
	(class_binding
		"=" @mid.class.2)) @scope.class

(method_definition
	"method" @open.meth
	("!" @open.meth)?
	"=" @mid.meth
	) @scope.meth
