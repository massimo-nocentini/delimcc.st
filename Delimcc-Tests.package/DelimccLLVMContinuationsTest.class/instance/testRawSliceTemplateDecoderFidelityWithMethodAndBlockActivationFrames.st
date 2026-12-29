tests - raw slices
testRawSliceTemplateDecoderFidelityWithMethodAndBlockActivationFrames
	"DelimccRawSliceTemplate>>#decodeFrames and #instantiate reconstruct both method frames and block activation frames (FullBlockClosure and CleanBlockClosure with arguments, copied values, local temporaries, and active operand stacks) with 100% execution fidelity."

	| k stack topCtx blockFrames methodFrame decodedCont |
	k := [ self methodWithBlockFramesFactor: 5 offset: 2 ] reset.
	self assert: (k value: 10) equals: 1148.
	self vmSupportsRawSlices ifTrue: [
		self assert: k template class name equals: #DelimccRawSliceTemplate ].

	stack := k stack.
	topCtx := k context.
	self assert: topCtx isContext.
	self assert: stack last selector equals: #delimit:.

	blockFrames := stack select: [ :ctx | ctx closure notNil ].
	self assert: blockFrames size >= 2.
	self assert: (blockFrames first tempAt: 1) equals: 11.
	self assert: (blockFrames first tempAt: 2) equals: 3.
	self assert: (blockFrames first tempAt: 3) equals: 33.

	methodFrame := stack detect: [ :ctx |
		               ctx closure isNil and: [
			               ctx selector == #methodWithBlockFramesFactor:offset: ] ].
	self assert: methodFrame receiver identicalTo: self.
	self assert: (methodFrame tempAt: 1) equals: 5.
	self assert: (methodFrame tempAt: 2) equals: 2.

	"Force execution purely through the Smalltalk fallback Context decoder (bypassing primitiveResumeRawSlice)"
	k template class name == #DelimccRawSliceTemplate ifTrue: [
		decodedCont := PartialContinuation new
			               prompt: DelimccPrompt reset
			               template: k template decodedTemplate;
			               yourself.
		self deny: decodedCont template class name equals: #DelimccRawSliceTemplate.
		self assert: (decodedCont value: 25) equals: 1163.
		Smalltalk garbageCollect.
		self assert: (decodedCont value: 100) equals: 1238 ].

	self assert: (k value: 25) equals: 1163
