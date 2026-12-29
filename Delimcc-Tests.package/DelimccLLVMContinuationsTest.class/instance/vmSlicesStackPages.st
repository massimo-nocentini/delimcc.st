helpers
vmSlicesStackPages
	"Answer whether the VM implements DelimccVM StackPage slicing primitives."

	^ (self marriedStateOf: nil) notNil
