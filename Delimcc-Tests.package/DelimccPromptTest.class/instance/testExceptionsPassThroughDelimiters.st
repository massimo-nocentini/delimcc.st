tests - basics
testExceptionsPassThroughDelimiters
	"The exceptions of the block of #delimit: reach the handlers around it."

	self assert: ([ p delimit: [ 1 / 0 ] ] on: ZeroDivide do: [ :e | e return: 7 ]) equals: 7.
	self assert: ([ p delimit: [ (Warning signal: 'w') ifNil: [ 3 ] ] ] on: Warning do: [ :e | e resume: nil ]) equals: 3.
	self assert: ([ p delimit: [ Error signal: 'e' ] ] on: Error do: [ :e | e messageText ]) equals: 'e'