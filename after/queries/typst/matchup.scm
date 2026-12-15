; (let
; 	"let" @open.let
; 	"=" @mid.let) @scope.let

(emph
	"_" @open.emph
	(text)
	"_" @close.emph
) @scope.emph

(raw_blck
	"```" @open.raw_blck
	"```" @close.raw_blck) @scope.raw_blck

(raw_span
	"`" @open.raw_span
	"`" @close.raw_span) @scope.raw_span

(math
	"$" @open.math
	"$" @close.math) @scope.math

(import
	"import" @mid.letx.0
	(":" @mid.letx.1)?
	(as "as" @mid.letx.1)?
	) @scope.letx

(let
	"let" @open.letx
	"=" @mid.letx
) @scope.letx

(code
	"#" @open.let
	(let
		"let" @mid.let.0
		"=" @mid.let.1)
) @scope.let

(code
	"#" @open.let
	(set
		"set" @mid.let.0
		)
) @scope.let

(code
	"#" @open.let
	(import
		"import" @mid.let.0
		(":" @mid.let.1)?
		(as "as" @mid.let.1)?
		)
) @scope.let

(list_of_items
	(item "-" @open.case)
	(item "-" @mid.case)
) @scope.case

(label
	"<" @open.label
	">" @close.label
	) @scope.label
