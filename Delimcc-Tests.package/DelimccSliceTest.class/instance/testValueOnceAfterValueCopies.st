tests - valueOnce
testValueOnceAfterValueCopies
	"Once an invocation with value: has kept a template, valueOnce: runs a copy of it, as value: does, and the continuation is not spent."

	| k |
	k := [ 1 + [ :kk | kk ] shift ] reset.
	self assert: (k value: 1) equals: 2.
	self assert: (k valueOnce: 5) equals: 6.
	self assert: (k value: 2) equals: 3