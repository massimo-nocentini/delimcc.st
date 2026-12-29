tests - callcc
testCallCCEscapeAcrossEnsureRunsUnwindExactlyOnce
	"Lexical escape via k value: across an inner ensure: block runs the ensure: unwind block once and only once, both with and without an outer reset."

	| r1 r2 |
	r1 := [ :k |
		      [ 100 + (k value: 42) ]
			      ensure: [ log add: #noResetEnsure ] ] callcc.
	self assert: r1 equals: 42.
	self assert: log asArray equals: #( #noResetEnsure ).

	log removeAll.
	r2 := [
		      10 + ([ :k |
			       [ 100 + (k value: 32) ]
				       ensure: [ log add: #withResetEnsure ] ] callcc) ] reset.
	self assert: r2 equals: 42.
	self assert: log asArray equals: #( #withResetEnsure )
