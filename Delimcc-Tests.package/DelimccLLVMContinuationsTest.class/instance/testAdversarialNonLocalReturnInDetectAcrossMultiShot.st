tests - adversarial
testAdversarialNonLocalReturnInDetectAcrossMultiShot
	"R2/R3 exactness: non-local ^ inside a block whose home is in the slice returns from that shot's own copy across multiple shots."

	| k1 k2 k3 |
	k1 := [ #( 1 2 3 ) detect: [ :x | ([ :k | k ] shift) = x ] ifNone: [ #none ] ] reset.
	self assert: (k1 value: 1) equals: 1.
	k2 := k1 value: 99.
	self assert: (k2 value: 2) equals: 2.
	k3 := k2 value: 88.
	self assert: (k3 value: 3) equals: 3.
	self assert: (k3 value: 77) equals: #none.
	Smalltalk garbageCollect.
	self assert: (k1 value: 1) equals: 1.
	self assert: (k2 value: 2) equals: 2
