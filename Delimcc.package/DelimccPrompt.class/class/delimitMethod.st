accessing
delimitMethod
	"Answer the current CompiledMethod DelimccPrompt>>#delimit: without caching a stale reference across recompilations."

	^ self >> #delimit:
