helpers
vmSupportsFastCallCC
	"Answer whether DelimccVM exports primitiveCallCCClassifyAndFindPrompt."

	^ (self callccClassificationOf: [ :k | 1 ]) notNil
