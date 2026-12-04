tests - marker frames
testDrefIsFoundAcrossTheHandlersOfTheProgram
	"The search of a binding goes through the on:do: frames of the program, of prompts and of the bindings of other variables."

	| v w |
	v := DelimitedDynamicVariable default: 0.
	w := DelimitedDynamicVariable default: 0.
	self assert: (v dlet: 1 in: [ w dlet: 2 in: [ [ [ v dref + w dref ] on: ZeroDivide do: [ :e | 0 ] ] ensure: [  ] ] ]) equals: 3.
	self assert: (v dlet: 1 in: [ v dlet: 2 in: [ [ v dref ] on: Error do: [ :e | 0 ] ] ]) equals: 2.
	self assert: (v dlet: 1 in: [ [ w dlet: 2 in: [ v dref ] ] reset ]) equals: 1.
	self assert: v dref equals: 0.
	self assert: ([ v dlet: 1 in: [ 1 / 0 ] ] on: ZeroDivide do: [ :e | e return: 9 ]) equals: 9