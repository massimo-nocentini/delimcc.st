helpers
probeRawSlicePrimitive
	"Probe whether DelimccVM exports primitiveResumeRawSlice. When the primitive does not exist, ec is #'not found' (or nil); when it exists, calling with 0 arguments fails with #'bad number of arguments'."

	<primitive: 'primitiveResumeRawSlice' module: 'DelimccVM' error: ec>
	^ ec
