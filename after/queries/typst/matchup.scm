; (let
; 	"let" @open.let
; 	"=" @mid.let) @scope.let

(content
	(item "-" @open.case)
	(item "-" @mid.case)
) @scope.case

(emph
	"_" @open.emph
	(text)
	"_" @close.emph
) @scope.emph

(raw_blck
	"```" @open.raw_blck
	"```" @close.raw_blck) @scope.raw_blck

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
