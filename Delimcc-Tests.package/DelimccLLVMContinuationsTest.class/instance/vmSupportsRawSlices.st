helpers
vmSupportsRawSlices
	"Answer whether the VM exports primitiveResumeRawSlice and the image defines DelimccRawSliceTemplate."

	| ec |
	(Smalltalk globals includesKey: #DelimccRawSliceTemplate) ifFalse: [ ^ false ].
	ec := self probeRawSlicePrimitive.
	^ ec notNil and: [ ec ~~ #'not found' ]
