tests - adversarial
testAdversarialExceptionHandlerResumePassOuterAcrossMultiShot
	"R6/R7 exactness: slices captured inside on:do: handlers support resume:, pass, and outer across multiple shots."

	self
		assert: (self isolated: [
				 | k |
				 k := [
					      [ (Warning signal: 'w') + 100 ]
						      on: Warning
						      do: [ :e |
							      | v |
							      v := [ :kk | kk ] shift.
							      e resume: v ] ] reset.
				 {
					 (k value: 5).
					 (k value: 12) } ])
		equals: #( 105 112 ).

	self
		assert: (self isolated: [
				 | k |
				 k := [
					      [
						      [ 1 / 0 ]
							      on: ZeroDivide
							      do: [ :e |
								      [ :kk | kk ] shift.
								      e pass ] ]
						      on: ZeroDivide
						      do: [ :e | 77 ] ] reset.
				 {
					 (k value: 1).
					 (k value: 2) } ])
		equals: #( 77 77 ).

	self
		assert: (self isolated: [
				 | k |
				 k := [
					      [
						      [ (Warning signal: 'w') + 10 ]
							      on: Warning
							      do: [ :e |
								      | v |
								      v := [ :kk | kk ] shift.
								      e resume: e outer + v ] ]
						      on: Warning
						      do: [ :e | e resume: 30 ] ] reset.
				 {
					 (k value: 1).
					 (k value: 2) } ])
		equals: #( 41 42 )
