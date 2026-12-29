tests - callcc
testCallCCClassifyPrimitiveBitmask
	"primitiveCallCCClassifyAndFindPrompt returns a SmallInteger bitmask distinguishing prompt presence and k usage classes (unused, escape-only, escaping/general, closure-captured, array-captured)."

	| unusedNoReset unusedWithReset escapeWithReset generalWithReset closureCaptureWithReset braceCaptureWithReset box |
	self vmSlicesStackPages ifFalse: [ ^ self ].
	self
		assert: self vmSupportsFastCallCC
		description: 'Expected DelimccVM>>primitiveCallCCClassifyAndFindPrompt to return a SmallInteger bitmask, got nil'.
	box := nil.
	unusedNoReset := self callccClassificationOf: [ :k | 42 ].
	unusedWithReset := [ self callccClassificationOf: [ :k | 42 ] ] reset.
	escapeWithReset := [ self callccClassificationOf: [ :k | 1 + (k value: 42) ] ] reset.
	generalWithReset := [ self callccClassificationOf: [ :k | box := k. 42 ] ] reset.
	closureCaptureWithReset := [ self callccClassificationOf: [ :k | [ k value: 1 ] ] ] reset.
	braceCaptureWithReset := [ self callccClassificationOf: [ :k | { k } ] ] reset.

	self assert: unusedNoReset isInteger.
	self assert: unusedWithReset isInteger.
	self assert: escapeWithReset isInteger.
	self assert: generalWithReset isInteger.
	self assert: closureCaptureWithReset isInteger.
	self assert: braceCaptureWithReset isInteger.

	self deny: unusedNoReset equals: unusedWithReset.
	self deny: unusedWithReset equals: escapeWithReset.
	self deny: escapeWithReset equals: generalWithReset.
	self deny: unusedWithReset equals: generalWithReset.

	self deny: closureCaptureWithReset equals: unusedWithReset.
	self deny: closureCaptureWithReset equals: escapeWithReset.
	self deny: braceCaptureWithReset equals: unusedWithReset.
	self deny: braceCaptureWithReset equals: escapeWithReset
