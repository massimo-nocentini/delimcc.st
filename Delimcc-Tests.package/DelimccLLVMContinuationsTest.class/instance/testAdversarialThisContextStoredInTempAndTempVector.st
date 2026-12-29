tests - adversarial
testAdversarialThisContextStoredInTempAndTempVector
	"R1/R5 exactness: storing thisContext directly in a temp or inside a temp vector re-points it to each shot's own active Context."

	| kDirect kVector |
	kDirect := [
		           | c v |
		           c := thisContext.
		           v := [ :k | k ] shift.
		           c == thisContext
			           ifTrue: [ v ]
			           ifFalse: [ -1 ] ] reset.
	self assert: (kDirect value: 11) equals: 11.
	Smalltalk garbageCollect.
	self assert: (kDirect value: 22) equals: 22.
	self assert: (kDirect value: 33) equals: 33.

	kVector := [
		           | c reader v |
		           reader := [ c ].
		           c := thisContext.
		           v := [ :k | k ] shift.
		           reader value == thisContext
			           ifTrue: [ v ]
			           ifFalse: [ -1 ] ] reset.
	self assert: (kVector value: 11) equals: 11.
	Smalltalk garbageCollect.
	self assert: (kVector value: 22) equals: 22.
	self assert: (kVector value: 33) equals: 33
