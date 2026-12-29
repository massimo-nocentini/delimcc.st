tests - callcc
testCallCCEscapingSharedTempVectorLoop50Reentries
	"Escaping call/cc shares outer temp vectors across 50 re-entries, matching Scheme call/cc shared-variable semantics."

	self
		assert: (self isolated: [
				 [
					 | m kc ticks |
					 ticks := 0.
					 m := [ :k |
						      kc := k.
						      0 ] callcc.
					 [ ticks := ticks + 1 ] value.
					 m < 50 ifTrue: [ kc value: m + 1 ].
					 {
						 m.
						 ticks } ] reset ])
		equals: #( 50 51 )
