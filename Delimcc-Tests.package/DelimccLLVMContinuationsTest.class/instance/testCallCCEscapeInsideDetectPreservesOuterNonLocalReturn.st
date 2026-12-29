tests - callcc
testCallCCEscapeInsideDetectPreservesOuterNonLocalReturn
	"k value: inside a detect: or loop predicate escapes only the callcc activation, preserving outer non-local ^ returns."

	| found |
	found := #( 1 2 3 4 ) detect: [ :x |
		         [ :k |
			         x = 3 ifTrue: [ k value: true ].
			         false ] callcc ].
	self assert: found equals: 3.
	self assert: (self escapeInsideLoopWithNonLocalReturn: 30) equals: 90.
	self assert: (self escapeInsideLoopWithNonLocalReturn: 99) equals: -1
