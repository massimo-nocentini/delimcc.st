helpers
deepShift: anInteger
	"Plain method-only recursion (no closures or temp vectors) ending in shift."

	anInteger = 0 ifTrue: [ ^ [ :k | k ] shift ].
	^ 1 + (self deepShift: anInteger - 1)
