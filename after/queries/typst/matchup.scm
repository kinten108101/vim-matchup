; (let
; 	"let" @open.let
; 	"=" @mid.let) @scope.let

(content
	(item "-" @mid.case)) @scope.case

(code
	"#" @open.let
	(let
		"let" @open.let
		"=" @mid.let)
) @scope.let
