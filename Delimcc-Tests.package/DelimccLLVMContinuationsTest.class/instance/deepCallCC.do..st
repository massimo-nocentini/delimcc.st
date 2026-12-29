helpers
deepCallCC: anInteger do: aUnaryBlock
	"Plain method-only recursion ending in aUnaryBlock callcc."

	anInteger = 0 ifTrue: [ ^ aUnaryBlock callcc ].
	^ 1 + (self deepCallCC: anInteger - 1 do: aUnaryBlock)
