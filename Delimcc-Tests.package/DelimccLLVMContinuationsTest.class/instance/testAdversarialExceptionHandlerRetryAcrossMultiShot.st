tests - adversarial
testAdversarialExceptionHandlerRetryAcrossMultiShot
	"Each multi-shot invocation of a slice inside on:do: calling retry gets its own temp vector state."

	self
		assert: (self isolated: [
				 | k |
				 k := [
					      | attempts lastVal |
					      attempts := 0.
					      lastVal := 0.
					      [
						      attempts := attempts + 1.
						      attempts < 2 ifTrue: [ 1 / 0 ].
						      attempts * 100 + lastVal ]
						      on: ZeroDivide
						      do: [ :e |
							      lastVal := [ :kk | kk ] shift.
							      e retry ] ] reset.
				 {
					 (k value: 7).
					 (k value: 8).
					 (k value: 9) } ])
		equals: #( 207 208 209 )
