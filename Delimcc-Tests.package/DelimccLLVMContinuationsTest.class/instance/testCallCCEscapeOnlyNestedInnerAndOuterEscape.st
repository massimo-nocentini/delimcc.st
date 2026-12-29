tests - callcc
testCallCCEscapeOnlyNestedInnerAndOuterEscape
	"Nested callcc blocks properly distinguish inner k2 escape from outer k1 escape."

	self
		assert: ([ :k1 | 10 + ([ :k2 | 100 + (k2 value: 5) ] callcc) ] callcc)
		equals: 15.
	self
		assert: ([ :k1 | 10 + ([ :k2 | 100 + (k1 value: 5) ] callcc) ] callcc)
		equals: 5.
	self
		assert: ([ 1000 + ([ :k1 | 10 + ([ :k2 | 100 + (k2 value: 5) ] callcc) + (k1 value: 42) ] callcc) ] reset)
		equals: 1042
