; ((if_expression
;    "if" @open.if
;    consequence: ("then" @mid.if.2) @scope.if
;  (#not-has-parent? @scope.if "else"))
;
; (
;   "else" @mid.if.1
;   (if_expression
;     "if" @mid.if.2
;     alternative: (
;       "then" @mid.if.2)?)

(begin_expression
  "begin" @open.begin
  "end" @close.begin) @scope.begin

; (module_definition
;   (module_binding
;     (structure
;       "struct" @open.class
;       "end" @close.class))) @scope.class
;
; (for_expression
;   "for" @open.loop
;   ("to")? @mid.loop.1
;   ("downto")? @mid.loop.1
;   (do_clause
;     "do" @mid.loop.2
;     "done" @close.loop)) @scope.loop
;
; (while_expression
;   "while" @open.loop
;   (do_clause
;     "do" @mid.loop.1
;     "done" @close.loop)) @scope.loop

(match_expression
  "match" @open.case
  "with" @mid.case.1
  "|" @mid.case.2) @scope.case

(type_declaration
  "type" @open.tcase
	(type_definition
		(":" @mid.tcase.0)?
		"=" @mid.tcase.1
		(variant_type (constructor_declaration
			"|" @mid.tcase.2
		))
	)
) @scope.tcase

; (try_expression
;   "try" @open.try
;   "with" @mid.try.1) @scope.try

(source_file
	(let_declaration
		"let" @open.case
		(":" @mid.case.0)?
		"=" @mid.case.1
		("and" @mid.case.2)?) @scope.case
)

(source_file
	(class_declaration
		"class" @open.case
		(type_definition
			"=" @mid.case.1
		)
		("and" @mid.case.2)?
	) @scope.case
)

(source_file
	(instance_declaration
		"instance" @open.case
		":" @mid.case.0
		"=" @mid.case.1
		("and" @mid.case.2)?) @scope.case
)

(let_expression
		"let" @open.letx
		(":" @mid.letx.0)?
		"=" @mid.letx.1
		("and" @mid.letx.2)? "in" @close.letx) @scope.letx

(let_open_expression
	"let" @open.letx
	"in" @close.letx) @scope.letx

