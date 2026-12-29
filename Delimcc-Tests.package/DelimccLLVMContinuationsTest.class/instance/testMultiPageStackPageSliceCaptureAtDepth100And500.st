tests - multipage
testMultiPageStackPageSliceCaptureAtDepth100And500
	"Multi-page primitiveCaptureStackSlice slices across StackPage boundaries (depths 100, 500, and 1000) without falling back to marrying every intermediate frame into a heap Context, and valueOnce: resumes the multi-page slice directly."

	| before k100 mid100 v100 k500 mid500 v500 k1000 mid1000 v1000 after1000 |
	self vmSlicesStackPages ifFalse: [ ^ self ].
	[ self deepShift: 5 ] reset valueOnce: 1.
	Smalltalk garbageCollect.
	before := Context allInstances size.
	k100 := [ self deepShift: 100 ] reset.
	mid100 := Context allInstances size.
	self assert: k100 isStackSliceMarried.
	self assert: (self marriedStateOf: (k100 instVarNamed: #bottom)) equals: true.
	self
		assert: mid100 - before < 35
		description: 'Multi-page capture at depth 100 married ' , (mid100 - before) asString , ' Contexts (expected < 35 boundary frames)'.
	v100 := k100 valueOnce: 7.
	self assert: v100 equals: 107.

	Smalltalk garbageCollect.
	before := Context allInstances size.
	k500 := [ self deepShift: 500 ] reset.
	mid500 := Context allInstances size.
	self assert: k500 isStackSliceMarried.
	self assert: (self marriedStateOf: (k500 instVarNamed: #bottom)) equals: true.
	self
		assert: mid500 - before < 80
		description: 'Multi-page capture at depth 500 married ' , (mid500 - before) asString , ' Contexts (expected < 80 boundary frames)'.
	v500 := k500 valueOnce: 7.
	self assert: v500 equals: 507.

	Smalltalk garbageCollect.
	before := Context allInstances size.
	k1000 := [ self deepShift: 1000 ] reset.
	mid1000 := Context allInstances size.
	self assert: k1000 isStackSliceMarried.
	self assert: (self marriedStateOf: (k1000 instVarNamed: #bottom)) equals: true.
	self
		assert: mid1000 - before < 150
		description: 'Multi-page capture at depth 1000 married ' , (mid1000 - before) asString , ' Contexts (expected < 150 boundary frames)'.
	v1000 := k1000 valueOnce: 7.
	after1000 := Context allInstances size.
	self assert: v1000 equals: 1007.
	self
		assert: after1000 - before < 160
		description: 'Multi-page valueOnce: at depth 1000 divorced intermediate frames (' , (after1000 - before) asString , ' Contexts, expected < 160)'
