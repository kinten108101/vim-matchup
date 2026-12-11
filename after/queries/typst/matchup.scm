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

(code
	"#" @open.let
	(let
		"let" @open.let
		"=" @mid.let)
) @scope.let
