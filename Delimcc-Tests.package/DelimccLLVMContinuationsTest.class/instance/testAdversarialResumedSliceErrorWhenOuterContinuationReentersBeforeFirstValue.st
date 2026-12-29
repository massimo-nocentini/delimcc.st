tests - adversarial
testAdversarialResumedSliceErrorWhenOuterContinuationReentersBeforeFirstValue
	"If an outer Continuation re-enters a captured slice before its first multi-shot k value:, DelimccResumedSliceError is signaled."

	| cont k entered |
	entered := false.
	self
		assert: (self isolated: [
				 | r |
				 r := [
					      | x |
					      x := Continuation currentDo: [ :c |
						           cont := c.
						           0 ].
					      x = 0
						      ifTrue: [
							      10 + ([ :kk |
								       k := kk.
								       #captured ] shift) ]
						      ifFalse: [ 200 + x ] ] reset.
				 entered ifFalse: [
					 entered := true.
					 cont value: 3 ].
				 r ])
		equals: 203.
	self assert: ((self isolated: [ k value: 5 ]) isKindOf: DelimccResumedSliceError)
