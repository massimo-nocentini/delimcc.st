private
ensureDivorced
	"Lazily divorce my live StackPage slice (if any) into ordinary heap Contexts."

	from ifNotNil: [ :top | self primitiveDivorceStackSlice: top ]
