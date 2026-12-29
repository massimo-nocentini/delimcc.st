tests - adversarial
testAdversarialTempVectorIsolationAcrossMultiShot
	"R5 exactness: slices owning temp vectors isolate mutations per shot (never aliasing the temp vector across shots via raw memcpy)."

	| kShallow kDeep |
	kShallow := [
		            | x |
		            x := 0.
		            [ x := x + ([ :k | k ] shift) ] value.
		            x ] reset.
	self assert: (kShallow value: 10) equals: 10.
	self assert: (kShallow value: 20) equals: 20.
	self assert: (kShallow value: 5) equals: 5.

	kDeep := [
		         | x |
		         x := 0.
		         [ x := x + (self deepShift: 100) ] value.
		         x ] reset.
	self assert: (kDeep value: 10) equals: 110.
	Smalltalk garbageCollect.
	self assert: (kDeep value: 20) equals: 120.
	self assert: (kDeep value: 5) equals: 105
