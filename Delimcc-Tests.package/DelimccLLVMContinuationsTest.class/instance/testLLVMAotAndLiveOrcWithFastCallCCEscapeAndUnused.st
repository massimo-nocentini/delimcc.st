tests - llvm aot
testLLVMAotAndLiveOrcWithFastCallCCEscapeAndUnused
	"Pass 3 <llvmAot> and live Tier-3 ORC native frames sitting above and around callcc handle unused-k normal return and immediate k value: escape across shallow and multi-page depths."

	self
		withLiveOrcOnSelectors: #( #aotFrameAboveCapture:block: #aotDeepCallCC:do: )
		do: [
			1 to: 10 do: [ :i |
				| rUnused rEscape rDeepEscape |
				rUnused := [
					           self
						           aotFrameAboveCapture: 5
						           block: [ self aotDeepCallCC: 8 do: [ :k | i * 10 ] ] ] reset.
				self assert: rUnused equals: 34 + (i * 10).

				rEscape := [
					           self
						           aotFrameAboveCapture: 5
						           block: [ self aotDeepCallCC: 8 do: [ :k | 999 + (k value: i * 10) ] ] ] reset.
				self assert: rEscape equals: 34 + (i * 10).

				rDeepEscape := [
					               self
						               aotFrameAboveCapture: 5
						               block: [ self aotDeepCallCC: 80 do: [ :k | 999 + (k value: i) ] ] ] reset.
				self assert: rDeepEscape equals: 142 + i ] ]
