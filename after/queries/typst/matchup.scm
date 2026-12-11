; (let
; 	"let" @open.let
; 	"=" @mid.let) @scope.let

(code
	"#" @open.let
	(let
		"let" @open.let
		"=" @mid.let)
) @scope.let
