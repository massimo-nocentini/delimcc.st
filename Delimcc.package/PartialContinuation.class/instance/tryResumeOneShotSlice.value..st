private
tryResumeOneShotSlice: aContext value: anObject
	"O(1) resume of an un-divorced one-shot StackPage slice. Pops caller (valueOnce:)
	 and switches directly to the slice's StackPage. Returns self on fallback."

	<primitive: 'primitiveResumeOneShotSlice' module: 'DelimccVM'>
	^ self
