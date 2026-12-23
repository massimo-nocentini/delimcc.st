tests
testOneShotStackPageSliceCaptureAndResume
	| p marriedDuringShift result |
	p := DelimccPrompt new.
	marriedDuringShift := nil.
	result := p delimit: [
		10 + (p shift: [ :k |
			marriedDuringShift := k isStackSliceMarried.
			k valueOnce: 32 ]) ].
	self assert: result equals: 42.
	self assert: marriedDuringShift equals: self vmSlicesStackPages
