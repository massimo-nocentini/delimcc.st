tests - callcc
testCallCCEscapeOnlyConditionalAndLoops
	"Conditional escape inside ifTrue:, whileTrue:, and to:do: inside callcc answers the escaped value cleanly."

	| classify rWhile rToDo |
	classify := [ :x |
		            [
			            100 + ([ :k |
				             x < 0 ifTrue: [ k value: -10 ].
				             x * 2 ] callcc) ] reset ].
	self assert: (classify value: -5) equals: 90.
	self assert: (classify value: 6) equals: 112.

	rWhile := [
		          [ :k |
			          | i acc |
			          i := 0.
			          acc := 0.
			          [ i < 100 ] whileTrue: [
				          i := i + 1.
				          acc := acc + i.
				          i = 10 ifTrue: [ k value: acc ] ].
			          -1 ] callcc ] reset.
	self assert: rWhile equals: 55.

	rToDo := [
		         [ :k |
			         | acc |
			         acc := 0.
			         1 to: 100 do: [ :i |
				         acc := acc + i.
				         i = 20 ifTrue: [ k value: acc ] ].
			         -1 ] callcc ] reset.
	self assert: rToDo equals: 210
