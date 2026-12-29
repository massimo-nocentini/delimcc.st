helpers
countMarriedContextsFrom: aContext
	"Walk the sender chain from aContext to nil and count how many frames remain married to a StackPage."

	| ctx count |
	ctx := aContext.
	count := 0.
	[ ctx isNil ] whileFalse: [
		(self marriedStateOf: ctx) == true ifTrue: [ count := count + 1 ].
		ctx := ctx sender ].
	^ count
