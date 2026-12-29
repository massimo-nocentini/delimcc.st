tests - adversarial
testLiveRecompilationOfDelimitMethodPreservesCapturedSlicesAndCallCC
	"Recompiling DelimccPrompt>>#delimit: in a live image must neither invalidate pre-recompilation StackPage/raw continuations nor break post-recompilation shift or callcc."

	| oldDelimit oldSource kLive kRaw kc firstCC newDelimit |
	oldDelimit := DelimccPrompt >> #delimit:.
	oldSource := oldDelimit sourceCode.
	kLive := [ 1 + [ :kk | kk ] shift + [ :kk | 100 ] shift ] reset.
	kRaw := [ 10 + [ :kk | kk ] shift + [ :kk | 200 ] shift ] reset.
	self assert: (kRaw value: 1) equals: 200.
	firstCC := [
		           50 + ([ :k |
			            kc := k.
			            3 ] callcc) ] reset.
	self assert: firstCC equals: 53.

	[
		newDelimit := DelimccPrompt compiler
			              source: oldSource;
			              compile.
		DelimccPrompt addSelectorSilently: #delimit: withMethod: newDelimit.
		self deny: (DelimccPrompt >> #delimit:) identicalTo: oldDelimit.

		self assert: [ 1000 + (kLive value: 2) ] reset equals: 1100.
		self assert: [ 1000 + (kRaw value: 2) ] reset equals: 1200.
		self assert: [ 1000 + (kc value: 7) ] reset equals: 57.
		self assert: [ 30 + ([ :k | 12 ] callcc) ] reset equals: 42.
		self assert: [ 30 + ([ :k | 999 + (k value: 12) ] callcc) ] reset equals: 42.
		self
			assert: [
				| m k2 |
				m := [ :k |
					     k2 := k.
					     0 ] callcc.
				m < 3 ifTrue: [ k2 value: m + 1 ].
				m ] reset
			equals: 3 ]
		ensure: [
			DelimccPrompt addSelectorSilently: #delimit: withMethod: oldDelimit ].
	self assert: (DelimccPrompt >> #delimit:) identicalTo: oldDelimit
