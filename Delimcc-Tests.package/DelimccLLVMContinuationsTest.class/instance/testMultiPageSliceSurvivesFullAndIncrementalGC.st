tests - multipage
testMultiPageSliceSurvivesFullAndIncrementalGC
	"Multi-page slices holding young heap objects in intermediate frame slots survive both incremental and full GC before one-shot and multi-shot resumption."

	#( 100 300 1000 ) do: [ :d |
		| kOne kMulti |
		kOne := [ self deepHeapHoldShift: d ] reset.
		Smalltalk garbageCollectMost.
		Smalltalk garbageCollect.
		self assert: (kOne valueOnce: 9) equals: d + 9.

		kMulti := [ self deepHeapHoldShift: d ] reset.
		Smalltalk garbageCollectMost.
		Smalltalk garbageCollect.
		self assert: (kMulti value: 10) equals: d + 10.
		Smalltalk garbageCollect.
		self assert: (kMulti value: 20) equals: d + 20 ]
