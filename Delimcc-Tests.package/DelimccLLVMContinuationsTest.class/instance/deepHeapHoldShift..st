helpers
deepHeapHoldShift: anInteger
	"Plain recursion holding a freshly allocated young Array in a frame temp across shift and GC."

	| box |
	box := {
		       anInteger.
		       (anInteger + 1) }.
	anInteger = 0 ifTrue: [ ^ ([ :k | k ] shift) + box first ].
	^ box second - box first + (self deepHeapHoldShift: anInteger - 1)
