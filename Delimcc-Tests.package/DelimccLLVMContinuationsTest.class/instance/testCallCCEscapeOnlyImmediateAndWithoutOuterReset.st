tests - callcc
testCallCCEscapeOnlyImmediateAndWithoutOuterReset
	"Immediate escape via k value: aborts the remainder of the callcc block both with and without an enclosing reset, across shallow and 500-frame multi-page depths."

	self assert: ([ :k | 1 + (k value: 42) ] callcc) equals: 42.
	self assert: ([ 10 + ([ :k | 1 + (k value: 32) ] callcc) ] reset) equals: 42.
	self assert: (self deepCallCC: 100 do: [ :k | 999 + (k value: 7) ]) equals: 107.
	self assert: ([ self deepCallCC: 500 do: [ :k | 999 + (k value: 7) ] ] reset) equals: 507
