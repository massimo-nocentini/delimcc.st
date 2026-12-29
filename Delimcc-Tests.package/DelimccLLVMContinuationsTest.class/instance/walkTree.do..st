helpers
walkTree: anInteger do: aBlock
	"Depth-anInteger binary walk using a non-NLR FullBlockClosure capturing self, anInteger, and aBlock (mirrors bench.st X2)."

	anInteger = 0 ifTrue: [ ^ aBlock value: 1 ].
	#( 0 1 ) do: [ :b | self walkTree: anInteger - 1 do: aBlock ]
