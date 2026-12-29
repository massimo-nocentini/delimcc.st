private
trySnapshotAndResumeSlice: aContext templateClass: aTemplateClass value: anObject
	"Snapshot a plain live StackPage slice into an instance of aTemplateClass ({ oopsArray . metaBytes }), install it in my template slot, clear from and bottom, and resume the slice directly for the first shot. Allocates nothing and mutates nothing on fallback."

	<primitive: 'primitiveSnapshotAndResumeSlice' module: 'DelimccVM'>
	^ self
