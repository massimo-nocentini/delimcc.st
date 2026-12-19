testing
isStackSliceMarried
	"Answer true iff my captured continuation currently resides on a live StackPage slice (not yet lazily divorced)."

	^ from notNil and: [ self primitiveIsStackSliceMarried: from ]
