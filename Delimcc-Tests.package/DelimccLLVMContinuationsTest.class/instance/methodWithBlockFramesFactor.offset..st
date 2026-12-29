helpers
methodWithBlockFramesFactor: factor offset: offset
	"Plain method frame activating both a non-NLR FullBlockClosure (with copied values, block argument, and local temps) and a CleanBlockClosure (with block arguments, local temp, and active expression-stack operand) around shift."

	| methodLocal outerBlock |
	methodLocal := factor + offset.
	outerBlock := [ :bArg |
		              | bTemp cleanRes |
		              bTemp := bArg + methodLocal.
		              cleanRes := [ :cArg1 :cArg2 |
			                          | cTemp |
			                          cTemp := cArg1 * cArg2.
			                          cTemp + ([ :kk | kk ] shift) ]
			                          value: bTemp
			                          value: 3.
		              bTemp * 100 + cleanRes ].
	^ (outerBlock value: 4) + factor
