tests - raw slices
testRawSliceSupportsNestedShiftInsideResumed100And1000FrameShot
	"A nested shift executed inside a resumed 100-frame or 1000-frame plain multi-shot slice finds the #delimit: frame at the bottom of the resumed slice across multiple shots and GCs."

	#( 100 1000 ) do: [ :d |
		| k |
		k := [ self deepShiftThenNestedShift: d ] reset.
		self assert: (k value: 1) equals: (d + 1 + 10) + (d + 1 + 20).
		Smalltalk garbageCollect.
		self assert: (k value: 2) equals: (d + 2 + 10) + (d + 2 + 20).
		Smalltalk garbageCollectMost.
		self assert: (k value: 3) equals: (d + 3 + 10) + (d + 3 + 20) ]
