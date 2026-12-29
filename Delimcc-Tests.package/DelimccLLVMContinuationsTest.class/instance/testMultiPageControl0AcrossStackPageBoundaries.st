tests - multipage
testMultiPageControl0AcrossStackPageBoundaries
	"control0: (includeDelimiter: false) works across single-page/multi-page boundary depths and multi-page slices, surviving GC and avoiding O(N) Context marriage fallback on slicing VMs."

	| p before k300 mid300 |
	p := DelimccPrompt new.
	#( 1 25 70 75 78 80 82 85 100 300 ) do: [ :d |
		| k |
		k := p delimit: [ self deepControl0: d on: p ].
		Smalltalk garbageCollectMost.
		Smalltalk garbageCollect.
		self assert: (k valueOnce: 12) equals: d + 12 ].
	self vmSlicesStackPages ifFalse: [ ^ self ].
	[ p delimit: [ self deepControl0: 5 on: p ] ] value valueOnce: 1.
	Smalltalk garbageCollect.
	before := Context allInstances size.
	k300 := p delimit: [ self deepControl0: 300 on: p ].
	mid300 := Context allInstances size.
	self assert: k300 isStackSliceMarried.
	self
		assert: mid300 - before < 65
		description: 'Multi-page control0: at depth 300 married ' , (mid300 - before) asString , ' Contexts (expected < 65 boundary frames)'.
	self deny: k300 stack last selector equals: #delimit:.
	self assert: (k300 valueOnce: 19) equals: 319
