private
framesForLastShot
	"Answer the contexts that #valueOnce: runs: my own contexts, without keeping their template, when this is my first invocation and I am not a copy made by callcc; otherwise what #framesForShot answers. An error or a terminate before I am spent gives my contexts back, so that I stay invocable."

	| top |
	template ifNotNil: [ ^ template instantiate ].
	originals ifNotNil: [ ^ self framesForShot ].
	top := from.
	from := nil.
	"No send since template was tested, as in #framesForShot."
	top ifNil: [ ^ self framesForShot ].
	^ [
	  | frames |
	  self primitiveDivorceStackSlice: top.
	  frames := self framesFrom: top upTo: nil.
	  self signalIfResumed: frames.
	  spent := true.
	  bottom := nil.
	  self withoutAbandonedSteppingGuards: frames ] ifCurtailed: [ spent ifNil: [ from := top ] ]