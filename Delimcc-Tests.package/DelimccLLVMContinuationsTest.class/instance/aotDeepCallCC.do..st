helpers - llvm aot
aotDeepCallCC: anInteger do: aUnaryBlock
	<llvmAot>
	anInteger = 0 ifTrue: [ ^ aUnaryBlock callcc ].
	^ (anInteger bitAnd: 3) + (self aotDeepCallCC: anInteger - 1 do: aUnaryBlock)
