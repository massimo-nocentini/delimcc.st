tests - raw slices
testRawSlicePreservesSenderChainForDynamicVariablesAtDepth100And1000
	"Resumed multi-shot slices at depths 100 and 1000 preserve full sender-chain visibility so DelimitedDynamicVariable>>#dref finds both caller bindings outside #delimit: and captured bindings inside the slice."

	| dyn |
	dyn := DelimitedDynamicVariable default: 0.
	#( 100 1000 ) do: [ :d |
		| kOuter kInner |
		kOuter := [ self deepShiftWithDynVar: d var: dyn ] reset.
		self assert: (dyn dlet: 10 in: [ kOuter value: 1 ]) equals: d + 11.
		Smalltalk garbageCollect.
		self assert: (dyn dlet: 40 in: [ kOuter value: 2 ]) equals: d + 42.
		self assert: (kOuter value: 3) equals: d + 3.

		kInner := [ dyn dlet: 70 in: [ self deepShiftWithDynVar: d var: dyn ] ] reset.
		self assert: (dyn dlet: 5 in: [ kInner value: 1 ]) equals: d + 71.
		Smalltalk garbageCollect.
		self assert: (dyn dlet: 9 in: [ kInner value: 2 ]) equals: d + 72 ]
