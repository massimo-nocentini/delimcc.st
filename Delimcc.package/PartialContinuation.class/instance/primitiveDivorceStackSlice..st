private
primitiveDivorceStackSlice: aContext
	"Lazily divorce aContext's live StackPage slice into heap Contexts for multi-shot / debugger / snapshot."

	<primitive: 'primitiveDivorceStackSlice' module: 'DelimccVM'>
	^ false
