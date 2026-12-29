tests - raw slices
testRawSliceMultiShotTemplateCreatedForPlainSlices
	"On VMs supporting raw slices, ordinary multi-shot k value: on plain married StackPage slices (shallow, 100-frame, and 1000-frame) promotes directly to a fixed plain DelimccRawSliceTemplate without divorcing to Context templates."

	self vmSlicesStackPages ifFalse: [ ^ self ].
	self
		assert: self vmSupportsRawSlices
		description: 'Expected DelimccVM>>primitiveResumeRawSlice and DelimccRawSliceTemplate to be available'.
	{
		10 -> [ 10 + [ :kk | kk ] shift ].
		100 -> [ self deepShift: 100 ].
		1000 -> [ self deepShift: 1000 ] } do: [ :assoc |
		| base k |
		base := assoc key.
		k := assoc value reset.
		self assert: k template isNil.
		self assert: k isStackSliceMarried equals: self vmSlicesStackPages.
		self assert: (k value: 1) equals: base + 1.
		self deny: k isStackSliceMarried.
		self assert: k template notNil.
		self assert: k template isPlain.
		self assert: k template isFixed.
		self assert: (k template class name == #DelimccRawSliceTemplate) equals: self vmSupportsRawSlices.
		self assert: k template class name equals: #DelimccRawSliceTemplate.
		self assert: k stack last selector equals: #delimit:.
		Smalltalk garbageCollect.
		self assert: (k value: 2) equals: base + 2.
		self assert: (k value: 3) equals: base + 3 ]
