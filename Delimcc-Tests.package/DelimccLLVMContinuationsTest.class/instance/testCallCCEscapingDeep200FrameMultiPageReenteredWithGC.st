tests - callcc
testCallCCEscapingDeep200FrameMultiPageReenteredWithGC
	"An escaped 200-frame multi-page call/cc continuation can be re-entered 5 times after its original reset returns, surviving full GCs between re-entries."

	self
		assert: (self isolated: [
				 | kc first results |
				 first := [
					          self
						          deepCallCC: 200
						          do: [ :k |
							          kc := k.
							          1 ] ] reset.
				 results := (1 to: 5) collect: [ :i |
						            Smalltalk garbageCollect.
						            [ 9000 + (kc value: i * 10) ] reset ].
				 {
					 first.
					 results asArray } ])
		equals: #( 201 #( 210 220 230 240 250 ) )
