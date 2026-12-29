tests - callcc
testCallCCEscapingInsideDetectIfNoneReenteredAfterReset
	"An escaped call/cc continuation captured inside detect:ifNone: re-runs its own copy of detect:ifNone:'s non-local return on each re-entry after the original reset has returned."

	self
		assert: (self isolated: [
				 | kc first |
				 first := [
					          (#( 1 2 3 )
						           detect: [ :x |
							           ([ :k |
							             x = 2 ifTrue: [ kc := k ].
							             x ] callcc) > 10 ]
						           ifNone: [ 0 ]) + 100 ] reset.
				 {
					 first.
					 [ 500 + (kc value: 99) ] reset.
					 Smalltalk garbageCollect isNil
						 ifTrue: [ 0 ]
						 ifFalse: [ [ 500 + (kc value: 0) ] reset ].
					 [ 500 + (kc value: 42) ] reset } ])
		equals: #( 100 102 100 102 )
