private
insertBelow: aContext frames: someContexts
	"Stitch someContexts, the contexts of an invocation, top first, between aContext and its sender: aContext returns into the top one, and the bottom one returns to the sender of aContext."

	| size |
	(size := someContexts size) = 0 ifTrue: [ ^ self ].
	(someContexts at: size) privSender: aContext sender.
	aContext privSender: (someContexts at: 1)