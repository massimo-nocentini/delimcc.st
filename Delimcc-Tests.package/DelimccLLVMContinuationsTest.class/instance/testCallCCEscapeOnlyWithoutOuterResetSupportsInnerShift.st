tests - callcc
testCallCCEscapeOnlyWithoutOuterResetSupportsInnerShift
	"Without an enclosing #reset, escape-only callcc self-delimits with its escape home strictly inside #reset, so an inner #shift captures the callcc activation cleanly across multiple shots and after callcc returns."

	| twoShotShift escaped escapeShift |
	twoShotShift := [ :s | (s value: 1) + (s value: 2) ].
	self
		assert: ([ :k |
			 | v |
			 v := twoShotShift shift.
			 v = 1 ifTrue: [ k value: 10 ].
			 20 ] callcc)
		equals: 30.

	escapeShift := [ :s | s ].
	escaped := [ :k |
		           | v |
		           v := escapeShift shift.
		           v = 1 ifTrue: [ k value: 42 ].
		           99 ] callcc.
	self assert: (escaped value: 1) equals: 42.
	Smalltalk garbageCollect.
	self assert: (escaped value: 2) equals: 99
