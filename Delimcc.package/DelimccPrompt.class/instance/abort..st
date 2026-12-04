derived
abort: anObject
	"Cut the contexts from my sender down to my nearest delimiter off the stack, the delimiter too, and answer anObject to the sender of the delimiter. Signal MissingResetException, and change nothing, when no delimiter of mine is there."

	| delimiter |
	delimiter := self delimiterFrom: thisContext sender.
	delimiter ifNil: [
		^ MissingResetException new
			  prompt: self;
			  signal ].
	thisContext privSender: delimiter sender.
	^ anObject