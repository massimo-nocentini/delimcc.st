tests - callcc
testCallCCEscapingInsideExceptionHandlersPassAndOuter
	"Escaped call/cc continuations captured inside on:do: handlers supporting pass and outer remain re-entrant across multiple re-entries."

	| passCount |
	passCount := 0.
	self
		assert: (self isolated: [
				 | kc first second third |
				 first := [
					          [
						          [ 1 / 0 ]
							          on: ZeroDivide
							          do: [ :e |
								          [ :k | kc := k ] callcc.
								          e pass ] ]
						          on: ZeroDivide
						          do: [ :e |
							          passCount := passCount + 1.
							          50 + passCount ] ] reset.
				 second := [ 1000 + (kc value: 0) ] reset.
				 third := [ 2000 + (kc value: 0) ] reset.
				 {
					 first.
					 second.
					 third } ])
		equals: #( 51 52 53 ).

	self
		assert: (self isolated: [
				 | kc first second |
				 first := [
					          [
						          [ Warning signal: 'w' ]
							          on: Warning
							          do: [ :e |
								          | v |
								          v := [ :k |
									               kc := k.
									               1 ] callcc.
								          e outer + v ] ]
						          on: Warning
						          do: [ :e | e resume: 40 ] ] reset.
				 second := [ 1000 + (kc value: 2) ] reset.
				 {
					 first.
					 second } ])
		equals: #( 41 42 )
