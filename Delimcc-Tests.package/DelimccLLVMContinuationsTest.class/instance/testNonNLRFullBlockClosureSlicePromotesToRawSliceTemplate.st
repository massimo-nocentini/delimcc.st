tests - raw slices
testNonNLRFullBlockClosureSlicePromotesToRawSliceTemplate
	"Slices containing non-NLR FullBlockClosures whose outerContext lies inside the slice (e.g. X2 tree-walk generators) safely share the non-NLR closures and promote directly to DelimccRawSliceTemplate."

	| k firstK steps replaySecond |
	k := [
		     self walkTree: 5 do: [ :x | [ :kk | kk ] shift ].
		     nil ] reset.
	firstK := k.
	steps := 0.
	[ k isNil ] whileFalse: [
		steps := steps + 1.
		k := k value: nil.
		steps = 1 ifTrue: [ replaySecond := k ] ].
	self assert: steps equals: 32.
	self vmSupportsRawSlices ifTrue: [
		self assert: firstK template class name equals: #DelimccRawSliceTemplate ].

	Smalltalk garbageCollect.
	steps := 0.
	k := replaySecond.
	[ k isNil ] whileFalse: [
		steps := steps + 1.
		k := k value: nil ].
	self assert: steps equals: 31
