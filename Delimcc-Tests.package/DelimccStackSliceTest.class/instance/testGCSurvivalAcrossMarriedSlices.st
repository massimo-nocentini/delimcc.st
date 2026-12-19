tests
testGCSurvivalAcrossMarriedSlices
	| p result |
	p := DelimccPrompt new.
	result := p delimit: [
		| a b |
		a := p shift: [ :k |
			Smalltalk garbageCollect.
			k valueOnce: 20 ].
		b := p shift: [ :k |
			Smalltalk garbageCollect.
			k valueOnce: 22 ].
		a + b ].
	self assert: result equals: 42
