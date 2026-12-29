helpers - llvm aot
withLiveOrcOnSelectors: selectorArray do: aBlock
	"If LLVMOrcEngine is loaded and available in this VM, compile and install each selector on self class as a live Tier-3 ORC native method while evaluating aBlock, retiring them afterwards."

	| orcClass engine |
	orcClass := Smalltalk globals at: #LLVMOrcEngine ifAbsent: [ nil ].
	(orcClass isNil or: [ orcClass isAvailable not ]) ifTrue: [ ^ aBlock value ].
	engine := orcClass default.
	engine enableForExplicitCompile.
	engine isEnabled ifFalse: [ ^ aBlock value ].
	^ [
		  selectorArray do: [ :sel |
			  | installed |
			  installed := engine compileAndInstall: (self class >> sel).
			  self assert: installed notNil ].
		  aBlock value ]
		  ensure: [
			  selectorArray do: [ :sel |
				  engine retireMethodIfInstalled: (self class >> sel) ] ]
