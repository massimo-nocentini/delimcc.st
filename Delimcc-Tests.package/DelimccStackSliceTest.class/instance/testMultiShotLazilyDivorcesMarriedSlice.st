tests
testMultiShotLazilyDivorcesMarriedSlice
	| p result |
	p := DelimccPrompt new.
	result := p delimit: [
		100 + (p shift: [ :k |
			| m1 v1 m2 v2 |
			m1 := k isStackSliceMarried.
			v1 := k value: 1.
			m2 := k isStackSliceMarried.
			v2 := k value: 2.
			{ m1. v1. m2. v2 } ]) ].
	self assert: result equals: { self vmSlicesStackPages. 101. false. 102 }
