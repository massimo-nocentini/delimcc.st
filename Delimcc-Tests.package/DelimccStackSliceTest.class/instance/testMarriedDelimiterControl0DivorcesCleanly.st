tests
testMarriedDelimiterControl0DivorcesCleanly
	| p delimCtx result |
	p := DelimccPrompt new.
	delimCtx := nil.
	result := p delimit: [
		delimCtx := thisContext sender.
		10 + (p control0: [ :k |
			Smalltalk garbageCollect.
			k valueOnce: 32 ]) ].
	self assert: result equals: 42.
	self assert: delimCtx isContext
