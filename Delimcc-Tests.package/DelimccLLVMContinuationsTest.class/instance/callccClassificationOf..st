helpers
callccClassificationOf: aBlock
	"Answer the SmallInteger bitmask returned by DelimccVM>>primitiveCallCCClassifyAndFindPrompt for aBlock, or nil when the VM does not support fast call/cc."

	^ self
		  primitiveCallCCClassify: aBlock
		  prompt: DelimccPrompt reset
		  delimitMethod: (DelimccPrompt >> #delimit:)
