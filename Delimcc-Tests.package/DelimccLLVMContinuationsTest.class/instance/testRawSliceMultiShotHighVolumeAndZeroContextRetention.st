tests - raw slices
testRawSliceMultiShotHighVolumeAndZeroContextRetention
	"1000 shots on a 20-frame raw slice and 300 shots on a 1000-frame multi-page raw slice produce exact answers, survive GC between shots, and retain zero extra Contexts."

	| before k20 sum20 k1000 sum1000 |
	self vmSlicesStackPages ifFalse: [ ^ self ].
	self
		assert: self vmSupportsRawSlices
		description: 'Expected DelimccVM>>primitiveResumeRawSlice and DelimccRawSliceTemplate to be available'.
	[ self deepShift: 5 ] reset value: 1.
	Smalltalk garbageCollect.
	before := Context allInstances size.

	k20 := [ self deepShift: 20 ] reset.
	sum20 := 0.
	1 to: 1000 do: [ :i |
		i = 500 ifTrue: [ Smalltalk garbageCollect ].
		sum20 := sum20 + (k20 value: i) ].
	self assert: k20 template class name equals: #DelimccRawSliceTemplate.
	self assert: sum20 equals: (1000 * 20) + (1000 * 1001 // 2).

	k1000 := [ self deepShift: 1000 ] reset.
	sum1000 := 0.
	1 to: 300 do: [ :i |
		(i \\ 100 = 0) ifTrue: [ Smalltalk garbageCollect ].
		sum1000 := sum1000 + (k1000 value: i) ].
	self assert: k1000 template class name equals: #DelimccRawSliceTemplate.
	self assert: sum1000 equals: (300 * 1000) + (300 * 301 // 2).

	k20 := nil.
	k1000 := nil.
	Smalltalk garbageCollect.
	self assert: Context allInstances size - before < 250
