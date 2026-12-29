tests - callcc
testCallCCUnusedKWithInnerShiftInsideOuterReset
	"Inside an outer reset, a shift inside a callcc body whose k is unused captures the outer continuation up to reset across shallow and multi-page depths."

	self
		assert: ([ 10 + ([ :k | [ :s | (s value: 1) + (s value: 2) ] shift ] callcc) ] reset)
		equals: 23.
	self
		assert: ([ self deepCallCC: 100 do: [ :k | [ :s | (s value: 1) + (s value: 2) ] shift ] ] reset)
		equals: 203
