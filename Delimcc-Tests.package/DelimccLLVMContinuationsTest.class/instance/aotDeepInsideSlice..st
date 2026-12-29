helpers - llvm aot
aotDeepInsideSlice: anInteger
	<llvmAot>
	anInteger = 0 ifTrue: [ ^ [ :k | k ] shift ].
	^ (anInteger bitAnd: 7) + (self aotDeepInsideSlice: anInteger - 1)
