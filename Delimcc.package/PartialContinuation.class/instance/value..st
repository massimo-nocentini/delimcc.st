evaluating
value: anObject
	"Run my contexts on top of the current call stack, anObject being the answer of the capture that reified me, and answer what they answer."

	template class == DelimccRawSliceTemplate ifTrue: [
		self
			tryResumeRawSlice: template oops
			meta: template meta
			value: anObject ].
	(template isNil and: [ originals isNil and: [ from notNil ] ]) ifTrue: [
		self
			trySnapshotAndResumeSlice: from
			templateClass: DelimccRawSliceTemplate
			value: anObject ].
	self insertBelow: thisContext.
	^ anObject
