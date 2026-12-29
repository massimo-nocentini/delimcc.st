testing
hasACopyOfEach: someContexts

	^ (self meta size bitShift: -4) = someContexts size
