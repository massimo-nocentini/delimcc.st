tests
testDebuggerContextInspectionDivorcesSlice
	| p capturedK m1 ctx m2 resumed |
	p := DelimccPrompt new.
	capturedK := nil.
	p delimit: [ 1 + (p shift: [ :k | capturedK := k. 0 ]) ].
	m1 := capturedK isStackSliceMarried.
	ctx := capturedK context.
	m2 := capturedK isStackSliceMarried.
	resumed := capturedK value: 41.
	self assert: m1 equals: self vmSlicesStackPages.
	self assert: ctx isContext.
	self deny: m2.
	self assert: resumed equals: 42
