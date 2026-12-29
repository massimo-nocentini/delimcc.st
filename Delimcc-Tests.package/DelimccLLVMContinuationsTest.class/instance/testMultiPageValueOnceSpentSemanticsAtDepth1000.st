tests - multipage
testMultiPageValueOnceSpentSemanticsAtDepth1000
	"valueOnce: on a 1000-frame multi-page continuation spends it without building a template."

	| k |
	k := [ self deepShift: 1000 ] reset.
	self assert: (k valueOnce: 25) equals: 1025.
	self assert: k template isNil.
	self should: [ k value: 1 ] raise: DelimccSpentContinuationError.
	self should: [ k valueOnce: 1 ] raise: DelimccSpentContinuationError
