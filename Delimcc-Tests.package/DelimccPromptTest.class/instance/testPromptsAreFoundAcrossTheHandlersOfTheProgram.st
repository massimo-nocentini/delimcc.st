tests - basics
testPromptsAreFoundAcrossTheHandlersOfTheProgram
	"The search of the delimiter goes through the on:do: frames of the program, the delimiters of other prompts and the bindings of dynamic variables, and stops at the delimiter of its own prompt."

	self
		assert: (p delimit: [ [ [ 1 + (p withSubCont: [ :k | k value: 10 ]) ] on: ZeroDivide do: [ :e | 0 ] ] on: Error do: [ :e | 0 ] ])
		equals: 11.
	self
		assert: (p delimit: [ q delimit: [ [ 1 + (p shift0: [ :k | (k value: 1) * 10 ]) ] on: Warning do: [ :e | e resume ] ] ])
		equals: 20.
	self
		assert: (p delimit: [ (DelimitedDynamicVariable default: 0) dlet: 1 in: [ 1 + (p shift0: [ :k | k value: 2 ]) ] ])
		equals: 3