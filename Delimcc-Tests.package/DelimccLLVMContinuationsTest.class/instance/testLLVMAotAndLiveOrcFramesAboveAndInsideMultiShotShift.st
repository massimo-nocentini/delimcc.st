tests - llvm aot
testLLVMAotAndLiveOrcFramesAboveAndInsideMultiShotShift
	"Pass 3 <llvmAot> and live Tier-3 ORC native frames work seamlessly above shift, inside both shallow and 120-frame multi-page captured slices (resumed 10 times), and as the caller invoking k value:."

	self
		withLiveOrcOnSelectors: #( #aotFrameAboveCapture:block: #aotDeepInsideSlice: #aotInvokeContinuation:times:base: )
		do: [
			| kShallow sumShallow kDeep sumDeep |
			kShallow := [ self aotFrameAboveCapture: 10 block: [ self aotDeepInsideSlice: 6 ] ] reset.
			sumShallow := self aotInvokeContinuation: kShallow times: 10 base: 100.
			self assert: sumShallow equals: 1635.

			kDeep := [ self aotFrameAboveCapture: 10 block: [ self aotDeepInsideSlice: 120 ] ] reset.
			Smalltalk garbageCollect.
			sumDeep := self aotInvokeContinuation: kDeep times: 10 base: 100.
			self assert: sumDeep equals: 5625 ]
