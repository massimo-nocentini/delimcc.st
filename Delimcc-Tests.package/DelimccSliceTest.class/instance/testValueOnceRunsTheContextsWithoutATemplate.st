tests - valueOnce
testValueOnceRunsTheContextsWithoutATemplate
	"valueOnce: runs the captured contexts themselves and keeps no template: the continuation is spent."

	| k |
	k := [ 1 + [ :kk | kk ] shift ] reset.
	self assert: (k valueOnce: 2) equals: 3.
	self assert: k template isNil.
	self should: [ k value: 3 ] raise: DelimccSpentContinuationError.
	self should: [ k valueOnce: 3 ] raise: DelimccSpentContinuationError