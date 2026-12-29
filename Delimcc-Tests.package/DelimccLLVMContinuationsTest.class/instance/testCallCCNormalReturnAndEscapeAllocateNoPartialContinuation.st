tests - callcc
testCallCCNormalReturnAndEscapeAllocateNoPartialContinuation
	"Fast call/cc allocates zero PartialContinuation instances when k is unused or used strictly for immediate lexical escape, even across multi-page depth 100."

	| before after |
	self vmSlicesStackPages ifFalse: [ ^ self ].
	self assert: ([ 10 + ([ :k | 32 ] callcc) ] reset) equals: 42.
	Smalltalk garbageCollect.
	before := PartialContinuation allInstances size.

	1 to: 25 do: [ :i |
		self assert: ([ 10 + ([ :k | 32 ] callcc) ] reset) equals: 42.
		self assert: ([ :k | 42 ] callcc) equals: 42.
		self assert: ([ 10 + ([ :k | 999 + (k value: 32) ] callcc) ] reset) equals: 42.
		self assert: ([ self deepCallCC: 100 do: [ :k | 999 + (k value: 7) ] ] reset) equals: 107 ].

	after := PartialContinuation allInstances size.
	self assert: after - before equals: 0
