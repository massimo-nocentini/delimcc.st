tests - valueOnce
testValueOnceOfADeepSlice
	"A slice of 500 contexts, with closures and an ensure: block, runs once with valueOnce:."

	| deep k log |
	log := OrderedCollection new.
	deep := nil.
	deep := [ :n | n = 0 ifTrue: [ [ :kk | kk ] shift ] ifFalse: [ [ 1 + (deep value: n - 1) ] ensure: [ n = 500 ifTrue: [ log add: #done ] ] ] ].
	k := [ deep value: 500 ] reset.
	self assert: (k valueOnce: 1) equals: 501.
	self assert: log asArray equals: #( done ).
	self should: [ k value: 1 ] raise: DelimccSpentContinuationError