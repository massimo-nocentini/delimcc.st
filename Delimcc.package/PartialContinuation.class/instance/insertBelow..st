private
insertBelow: aContext
	"Stitch the contexts of an invocation between aContext and its sender: aContext returns into the top one, and the bottom one returns to the sender of aContext."

	self insertBelow: aContext frames: self framesForShot