tests - callcc
testCallCCUnusedKWithInnerShiftWithoutOuterReset
	"Without an enclosing reset, callcc self-delimits so an inner shift inside the callcc body still finds a prompt (must NOT fail with MissingResetException even when k is unused!)."

	self assert: ([ :k | [ :s | 42 ] shift ] callcc) equals: 42.
	self assert: ([ :k | 10 + ([ :s | (s value: 1) + (s value: 2) ] shift) ] callcc) equals: 23
