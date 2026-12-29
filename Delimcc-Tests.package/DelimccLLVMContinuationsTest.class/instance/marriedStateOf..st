helpers
marriedStateOf: anObject
	"Answer whether anObject is a context on a live StackPage slice, or nil when the VM has no DelimccVM primitives."

	<primitive: 'primitiveIsStackSliceMarried' module: 'DelimccVM'>
	^ nil
