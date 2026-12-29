tests - llvm aot
testLLVMAotAndLiveOrcFramesReenteredViaEscapingCallCC
	"Pass 3 <llvmAot> and live Tier-3 ORC native frames captured inside an escaping 80-frame multi-page call/cc continuation can be re-entered 10 times after the original reset returns."

	self
		withLiveOrcOnSelectors: #( #aotFrameAboveCapture:block: #aotDeepCallCC:do: #aotInvokeContinuation:times:base: )
		do: [
			self
				assert: (self isolated: [
						 | kc first sum |
						 first := [
							          self
								          aotFrameAboveCapture: 5
								          block: [
									          self
										          aotDeepCallCC: 80
										          do: [ :k |
											          kc := k.
											          1 ] ] ] reset.
						 Smalltalk garbageCollect.
						 sum := self
							        aotInvokeContinuation: [ :v |
								        v = 15 ifTrue: [ Smalltalk garbageCollect ].
								        [ 9000 + (kc value: v) ] reset ]
							        times: 10
							        base: 10.
						 {
							 first.
							 sum } ])
				equals: #( 143 1575 ) ]
