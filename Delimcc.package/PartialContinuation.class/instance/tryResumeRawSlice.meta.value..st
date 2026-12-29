private
tryResumeRawSlice: oopsArray meta: metaBytes value: anObject
	"Unpack a DelimccRawSliceTemplate directly onto fresh StackPages without materializing heap Contexts. Returns self on fallback."

	<primitive: 'primitiveResumeRawSlice' module: 'DelimccVM'>
	^ self
