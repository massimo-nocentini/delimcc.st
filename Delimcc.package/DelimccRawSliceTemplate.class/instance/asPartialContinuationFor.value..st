evaluating
asPartialContinuationFor: aPrompt value: anObject

	^ (PartialContinuation new
		   prompt: aPrompt template: self;
		   yourself) value: anObject
