tests - callcc
testCallCCUnusedKWithAndWithoutResetAcrossDepths
	"callcc whose k parameter is unused answers the block's result both with and without an enclosing reset at depths 0, 10, 100, and 500."

	self assert: ([ :k | 42 ] callcc) equals: 42.
	self assert: ([ [ :k | 42 ] callcc ] reset) equals: 42.
	#( 0 10 100 500 ) do: [ :d |
		self assert: (self deepCallCC: d do: [ :k | 42 ]) equals: d + 42.
		self assert: ([ self deepCallCC: d do: [ :k | 42 ] ] reset) equals: d + 42 ]
