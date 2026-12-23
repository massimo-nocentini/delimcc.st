helpers
marriedStateOf: anObject
	"Answer whether anObject is a context on a live StackPage slice, or nil when the VM has no DelimccVM primitives. PartialContinuation>>#primitiveIsStackSliceMarried: answers false in both cases, which is right for its senders but cannot tell a VM without slices from a slice that was not made."

	<primitive: 'primitiveIsStackSliceMarried' module: 'DelimccVM'>
	^ nil
