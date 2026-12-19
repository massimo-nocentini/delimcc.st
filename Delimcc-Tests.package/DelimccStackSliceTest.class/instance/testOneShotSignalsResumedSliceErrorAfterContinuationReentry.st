tests
testOneShotSignalsResumedSliceErrorAfterContinuationReentry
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
					ifFalse: [ 100 + x ] ] reset.
			entered ifFalse: [
				entered := true.
				cont value: 1 ].
			r ])
		equals: 101.
	self assert: ((self isolated: [ k valueOnce: 5 ]) isKindOf: DelimccResumedSliceError)
