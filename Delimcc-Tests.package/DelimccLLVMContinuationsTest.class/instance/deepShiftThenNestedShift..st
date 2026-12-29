helpers
deepShiftThenNestedShift: anInteger
	"Plain method-only recursion ending in shift, followed after resumption by a second nested shift to the bottom #delimit: frame."

	| v |
	anInteger = 0 ifTrue: [
		v := [ :k | k ] shift.
		^ v + ([ :k2 | (k2 value: 10) + (k2 value: 20) ] shift) ].
	^ 1 + (self deepShiftThenNestedShift: anInteger - 1)
