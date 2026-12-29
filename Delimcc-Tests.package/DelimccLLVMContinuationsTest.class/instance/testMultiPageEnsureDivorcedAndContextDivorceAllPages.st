tests - multipage
testMultiPageEnsureDivorcedAndContextDivorceAllPages
	"ensureDivorced and context must divorce every StackPage of a multi-page slice (not merely the top StackPage), leaving zero married contexts anywhere along the sender chain."

	| k k2 ctx |
	self vmSlicesStackPages ifFalse: [ ^ self ].
	k := [ self deepShift: 300 ] reset.
	self assert: k isStackSliceMarried.
	k ensureDivorced.
	self deny: k isStackSliceMarried.
	self assert: (self countMarriedContextsFrom: (k instVarNamed: #from)) equals: 0.
	self assert: (k valueOnce: 11) equals: 311.

	k2 := [ self deepShift: 300 ] reset.
	self assert: k2 isStackSliceMarried.
	ctx := k2 context.
	self assert: ctx isContext.
	self deny: k2 isStackSliceMarried.
	self assert: (self countMarriedContextsFrom: (k2 instVarNamed: #from)) equals: 0.
	self assert: (k2 value: 11) equals: 311.
	self assert: (k2 value: 22) equals: 322
