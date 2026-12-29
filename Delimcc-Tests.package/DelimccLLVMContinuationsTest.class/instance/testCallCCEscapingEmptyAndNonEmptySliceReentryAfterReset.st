tests - callcc
testCallCCEscapingEmptyAndNonEmptySliceReentryAfterReset
	"Re-entering an escaped call/cc continuation inside a later reset aborts the surrounding prefix up to that reset and runs the captured continuation (empty or non-empty)."

	self
		assert: (self isolated: [
				 | kc r1 r2 r3 |
				 r1 := [
					       [ :k |
						       kc := k.
						       #first ] callcc ] reset.
				 r2 := [ 100 + (kc value: 7) ] reset.
				 r3 := [ 200 + (kc value: 9) ] reset.
				 {
					 r1.
					 r2.
					 r3 } ])
		equals: #( #first 7 9 ).

	self
		assert: (self isolated: [
				 | kc2 a1 a2 a3 |
				 a1 := [
					       10 + ([ :k |
						        kc2 := k.
						        5 ] callcc) ] reset.
				 a2 := [ 100 + (kc2 value: 7) ] reset.
				 a3 := [ 200 + (kc2 value: 32) ] reset.
				 {
					 a1.
					 a2.
					 a3 } ])
		equals: #( 15 17 42 )
