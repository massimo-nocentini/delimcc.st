helpers
deepControl0: anInteger on: aPrompt
	"Plain method-only recursion ending in control0: (includeDelimiter: false)."

	anInteger = 0 ifTrue: [ ^ aPrompt control0: [ :k | k ] ].
	^ 1 + (self deepControl0: anInteger - 1 on: aPrompt)
