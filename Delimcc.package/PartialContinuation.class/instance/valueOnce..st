evaluating
valueOnce: anObject
	"Run my contexts as #value: does, knowing that I will not be invoked again, anObject being the answer of the capture that reified me, and answer what they answer.
My first invocation, when it is this one, runs my own contexts without keeping their template, so it copies nothing; I am spent then, and a later invocation signals DelimccSpentContinuationError. A generator that resumes each of its continuations once saves the copy that #value: keeps for a later invocation. Once I have a template (an invocation with #value:), and for the copies made by callcc, this is #value:."

	template class == DelimccRawSliceTemplate ifTrue: [
		self
			tryResumeRawSlice: template oops
			meta: template meta
			value: anObject ].
	(template isNil and: [ originals isNil and: [ from notNil ] ]) ifTrue: [
		| top bot |
		top := from.
		bot := bottom.
		from := nil.
		spent := true.
		bottom := nil.
		self tryResumeOneShotSlice: top value: anObject.
		spent := nil.
		bottom := bot.
		from := top ].
	self insertBelow: thisContext frames: self framesForLastShot.
	^ anObject
