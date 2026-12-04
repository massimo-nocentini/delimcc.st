tests - basics
testAbortWithoutADelimiterSignalsMissingReset

	self assert: (p delimit: [ 1 + (p abort: 41) ]) equals: 41.
	self assert: (p delimit: [ q delimit: [ 1 + (p abort: 41) ] ]) equals: 41.
	self should: [ p abort: 1 ] raise: MissingResetException